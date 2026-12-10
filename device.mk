#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Tablet flags
TARGET_HAS_LIVEDISPLAY_SYSFS := false
TARGET_IS_WIFI_ONLY := true
TARGET_HAS_CUSTOM_AUDIO_RESOURCEMANAGER := true

# Inherit from nubia sm8650-common
$(call inherit-product, device/nubia/sm8650-common/common.mk)

DEVICE_PATH := device/nubia/qvanise

# Audio
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/audio/mixer_paths_pineapple_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_pineapple/mixer_paths_pineapple_mtp.xml \
    $(DEVICE_PATH)/rootdir/etc/init.audio.awinic882xx.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.audio.awinic882xx.rc \
    $(DEVICE_PATH)/rootdir/etc/touchscreen_zte.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/touchscreen_zte.rc \
    $(DEVICE_PATH)/audio/resourcemanager_pineapple_mtp.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio/sku_pineapple/resourcemanager_pineapple_mtp.xml \
    $(DEVICE_PATH)/rootdir/etc/init.qvanise.display.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.qvanise.display.rc \
    frameworks/native/data/etc/tablet_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_core_hardware.xml

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResQvanise \
    SettingsProviderResQvanise \
    SystemUIResQvanise

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Inherit from proprietary targets
$(call inherit-product, vendor/nubia/qvanise/qvanise-vendor.mk)
