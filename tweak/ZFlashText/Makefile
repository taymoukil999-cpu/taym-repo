TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZFlashText
ZFlashText_FILES := Tweak.m
ZFlashText_CFLAGS := -fobjc-arc -fobjc-exceptions
ZFlashText_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
