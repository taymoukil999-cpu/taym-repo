TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZCallRecord
ZCallRecord_FILES := Tweak.m
ZCallRecord_CFLAGS := -fobjc-arc -fobjc-exceptions
ZCallRecord_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
