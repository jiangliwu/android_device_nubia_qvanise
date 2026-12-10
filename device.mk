#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Tablet flags
TARGET_HAS_LIVEDISPLAY_SYSFS := false
TARGET_IS_WIFI_ONLY := true

# Inherit from nubia sm8650-common
$(call inherit-product, device/nubia/sm8650-common/common.mk)

DEVICE_PATH := device/nubia/qvanise

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/rootdir/etc/touchscreen_zte.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/touchscreen_zte.rc \
    $(DEVICE_PATH)/rootdir/etc/init.qvanise.display.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.qvanise.display.rc \
    frameworks/native/data/etc/tablet_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_core_hardware.xml

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Inherit from proprietary targets
$(call inherit-product, vendor/nubia/qvanise/qvanise-vendor.mk)
