# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11

include device/oppo/sdm660-common/BoardConfigCommon.mk

TARGET_SCREEN_HEIGHT := 1920
TARGET_KERNEL_CONFIG += vendor/oppo/R11.config

# Each vendor manifest advertises only the control on that panel.
_r11_livedisplay := hardware/lineage/interfaces/livedisplay/aidl/sysfs/vendor.lineage.livedisplay-service.sysfs
DEVICE_MANIFEST_SKUS := 16051 16103 16118
DEVICE_MANIFEST_16051_FILES := $(DEVICE_MANIFEST_FILE) $(_r11_livedisplay)-se.xml
DEVICE_MANIFEST_16103_FILES := $(DEVICE_MANIFEST_FILE) $(_r11_livedisplay)-ab.xml
DEVICE_MANIFEST_16118_FILES := $(DEVICE_MANIFEST_FILE) $(_r11_livedisplay)-se.xml
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
