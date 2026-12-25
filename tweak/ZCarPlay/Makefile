TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZCarPlay
ZCarPlay_FILES := Tweak.m
ZCarPlay_CFLAGS := -fobjc-arc -fobjc-exceptions
ZCarPlay_FRAMEWORKS := UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
