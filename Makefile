BIN = build
OS ?= $(shell uname -s)
ARCH ?= $(shell uname -m)
WITH_MICROPHONE ?= 0

ifeq ($(filter arm64 aarch64,$(ARCH)),)
$(error Unsupported architecture $(ARCH). An ARM64 target is required)
endif

ifeq ($(OS),Darwin)
ASM = asm/macos-arm64
MIC_PLIST = platform/macos/MicrophoneInfo.plist
MIC_LIBS = -framework AudioToolbox -framework AVFoundation -lobjc \
           -Wl,-sectcreate,__TEXT,__info_plist,$(MIC_PLIST)
else ifeq ($(OS),Linux)
ASM = asm/linux-arm64
MIC_LIBS = -lasound
else
$(error Unsupported OS $(OS). Choose Darwin or Linux)
endif

PROGRAMS = $(BIN)/lifx-control
CONTROLLER = $(ASM)/controller.S
ifeq ($(WITH_MICROPHONE),1)
PROGRAMS += $(BIN)/lifx-microphone
CONTROLLER += $(ASM)/executable_path.s
HELPER = $(ASM)/microphone.s $(ASM)/capture.s
else ifneq ($(WITH_MICROPHONE),0)
$(error WITH_MICROPHONE must be 0 or 1)
endif

CONFIG = $(BIN)/.config-$(OS)-mic$(WITH_MICROPHONE)
.PHONY: all test clean
all: $(PROGRAMS)

$(BIN):
	mkdir -p $@

# Force a relink even if switching modes within the same timestamp tick.
ifeq ($(wildcard $(CONFIG)),)
.PHONY: force-relink
$(PROGRAMS): force-relink
endif
$(CONFIG): | $(BIN)
	$(RM) $(BIN)/.config-*-mic* $(BIN)/lifx-microphone
	touch $@

$(BIN)/lifx-control: $(CONTROLLER) asm/help.inc $(CONFIG) Makefile
	$(CC) $(ASFLAGS) -DWITH_MICROPHONE=$(WITH_MICROPHONE) $(LDFLAGS) \
		-o $@ $(CONTROLLER) $(LDLIBS) -lm

ifeq ($(WITH_MICROPHONE),1)
$(BIN)/lifx-microphone: $(HELPER) $(MIC_PLIST) $(CONFIG) Makefile
	$(CC) $(ASFLAGS) $(LDFLAGS) -o $@ $(HELPER) $(MIC_LIBS) $(LDLIBS) -lm
endif

test: all
	python3 test_cli.py
ifeq ($(WITH_MICROPHONE),1)
	$(BIN)/lifx-microphone --self-test
endif

clean:
	$(RM) $(BIN)/lifx-control $(BIN)/lifx-microphone $(BIN)/.config-*-mic*
