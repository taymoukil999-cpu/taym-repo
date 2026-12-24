TARGET := iphone:clang:latest:15.0
ARCHS := arm64
INSTALL_TARGET_PROCESSES := SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ZIsland
ZIsland_FILES := Tweak.m
ZIsland_CFLAGS := -fobjc-arc -fobjc-exceptions
ZIsland_FRAMEWORKS := UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
