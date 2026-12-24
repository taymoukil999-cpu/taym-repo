TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZEmoji
ZEmoji_FILES := Tweak.m
ZEmoji_CFLAGS := -fobjc-arc -fobjc-exceptions
ZEmoji_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
