#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

include device/nubia/sm8650-common/BoardConfigCommon.mk

DEVICE_PATH := device/nubia/qvanise
KERNEL_PREBUILT_PATH := device/nubia/qvanise-kernel

# Display
TARGET_SCREEN_DENSITY := 400

# Recovery (Qualcomm atomic DRM backend required for dual-LM DSC panel)
$(call soong_config_set_bool,recovery,target_recovery_uses_qti_drm,true)
$(call soong_config_set_bool,qtidisplay,legacy_cwb_config,true)

# Fingerprint (Side Silead sensor, not UDFPS)
SOONG_CONFIG_qtidisplay_udfps := false

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# RIL (Wi-Fi only tablet)
ENABLE_VENDOR_RIL_SERVICE := false

# Security patch
BOOT_SECURITY_PATCH := 2025-12-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# SELinux
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

include vendor/nubia/qvanise/BoardConfigVendor.mk
