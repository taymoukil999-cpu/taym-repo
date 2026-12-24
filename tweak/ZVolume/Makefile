TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZVolume
ZVolume_FILES := Tweak.m
ZVolume_CFLAGS := -fobjc-arc -fobjc-exceptions
ZVolume_FRAMEWORKS := UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
