TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := Preferences

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZVersion
ZVersion_FILES := Tweak.m
ZVersion_CFLAGS := -fobjc-arc -fobjc-exceptions
ZVersion_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
