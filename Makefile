TARGET = :clang
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = SiriEntitlementBypass
SiriEntitlementBypass_FILES = Tweak.x
SiriEntitlementBypass_FRAMEWORKS = Intents

include $(THEOS_MAKE_PATH)/tweak.mk
