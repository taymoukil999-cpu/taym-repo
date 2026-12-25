TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := Zholdcus
Zholdcus_FILES := Tweak.m
Zholdcus_CFLAGS := -fobjc-arc -fobjc-exceptions
Zholdcus_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
