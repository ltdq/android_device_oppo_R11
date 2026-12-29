# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11

include device/oppo/sdm660-common/common.mk

$(call inherit-product-if-exists, vendor/oppo/R11/R11-vendor.mk)

# Display
PRODUCT_PACKAGES += vendor.lineage.livedisplay-service.r11

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
PRODUCT_PACKAGES += \
    FrameworkResOverlay16103 \
    FrameworkResOverlay16118

# Navigation keys
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/keylayout/touchpanel_kpd.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/touchpanel_kpd.kl
