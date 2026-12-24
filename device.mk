# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11

include device/oppo/sdm660-common/common.mk

$(call inherit-product-if-exists, vendor/oppo/R11/R11-vendor.mk)

PRODUCT_PACKAGES += vendor.lineage.livedisplay-service.r11
