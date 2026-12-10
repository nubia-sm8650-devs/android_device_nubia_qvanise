#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from device.
$(call inherit-product, device/nubia/qvanise/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Boot animation
TARGET_SCREEN_HEIGHT := 2880
TARGET_SCREEN_WIDTH := 1800

PRODUCT_BRAND := nubia
PRODUCT_DEVICE := qvanise
PRODUCT_MANUFACTURER := nubia
PRODUCT_MODEL := NT01
PRODUCT_NAME := lineage_qvanise
PRODUCT_SYSTEM_DEVICE := PQ83P02
PRODUCT_SYSTEM_NAME := CN_PQ83P02

PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-zte

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-user 15 AQ3A.240812.002 20251225.150142 release-keys" \
    BuildFingerprint=nubia/CN_PQ83P02/PQ83P02:15/AQ3A.240812.002/20251225.150142:user/release-keys \
    DeviceName=PQ83P02 \
    DeviceProduct=CN_PQ83P02 \
    SystemDevice=PQ83P02 \
    SystemName=CN_PQ83P02
