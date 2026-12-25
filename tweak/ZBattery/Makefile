TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := Preferences

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZBattery
ZBattery_FILES := Tweak.m
ZBattery_CFLAGS := -fobjc-arc -fobjc-exceptions
ZBattery_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
