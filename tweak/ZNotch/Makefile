TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZNotch
ZNotch_FILES := Tweak.m
ZNotch_CFLAGS := -fobjc-arc -fobjc-exceptions
ZNotch_FRAMEWORKS := UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
