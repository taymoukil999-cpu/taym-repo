TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZWeight
ZWeight_FILES := Tweak.m
ZWeight_CFLAGS := -fobjc-arc -fobjc-exceptions
ZWeight_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
