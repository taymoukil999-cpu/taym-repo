TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZCast
ZCast_FILES := Tweak.m
ZCast_CFLAGS := -fobjc-arc -fobjc-exceptions
ZCast_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
