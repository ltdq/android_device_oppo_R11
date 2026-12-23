# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11

include device/oppo/sdm660-common/BoardConfigCommon.mk

TARGET_SCREEN_HEIGHT := 1920
TARGET_KERNEL_CONFIG += vendor/oppo/R11.config
