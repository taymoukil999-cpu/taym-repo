TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZBox
ZBox_FILES := Tweak.m
ZBox_CFLAGS := -fobjc-arc -fobjc-exceptions
ZBox_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
