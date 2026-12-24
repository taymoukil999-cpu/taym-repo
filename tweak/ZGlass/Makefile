TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZGlass
ZGlass_FILES := Tweak.m
ZGlass_CFLAGS := -fobjc-arc -fobjc-exceptions
ZGlass_FRAMEWORKS := UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
