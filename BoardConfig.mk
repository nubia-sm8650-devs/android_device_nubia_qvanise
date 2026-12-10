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

# Kernel (Prebuilt PQ83P02 GKI 6.1 + stock DTBO/DTB/DLKM modules)
TARGET_FORCE_PREBUILT_KERNEL := true
TARGET_PREBUILT_KERNEL := $(KERNEL_PREBUILT_PATH)/Image
BOARD_USES_QCOM_MERGE_DTBS_SCRIPT := false
TARGET_NEEDS_DTBOIMAGE := false
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_PREBUILT_PATH)/dtbo.img
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_PREBUILT_PATH)/dtb

BOARD_VENDOR_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_PATH)/vendor_dlkm_modules/*.ko)
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PREBUILT_PATH)/vendor_dlkm_modules/modules.load))
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(KERNEL_PREBUILT_PATH)/vendor_dlkm_modules/modules.blocklist

BOARD_VENDOR_RAMDISK_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_PATH)/vendor_ramdisk_modules/*.ko)
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PREBUILT_PATH)/vendor_ramdisk_modules/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PREBUILT_PATH)/vendor_ramdisk_modules/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_BLOCKLIST_FILE := $(KERNEL_PREBUILT_PATH)/vendor_ramdisk_modules/modules.blocklist

BOARD_SYSTEM_KERNEL_MODULES := $(wildcard $(KERNEL_PREBUILT_PATH)/system_dlkm_modules/*.ko)
BOARD_SYSTEM_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_PREBUILT_PATH)/system_dlkm_modules/modules.load))
SYSTEM_KERNEL_MODULES :=
BOOT_KERNEL_MODULES :=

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
