TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := roothide

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := SmoothRender
SmoothRender_FILES := Tweak.xm
SmoothRender_CFLAGS := -fobjc-arc
SmoothRender_FRAMEWORKS := Foundation UIKit QuartzCore

include $(THEOS_MAKE_PATH)/tweak.mk
