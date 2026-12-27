#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Konfigurasi dasar produk AOSP (sesuai arsitektur 32-bit ARM pada ice)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit PBRP common configuration
$(call inherit-product, vendor/pb/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/xiaomi/ice/device.mk)

# Device identifiers
PRODUCT_NAME := pb_ice
PRODUCT_DEVICE := ice
PRODUCT_BRAND := Xiaomi
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi A1
PRODUCT_RELEASE_NAME := Redmi A1
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Maintainer (satu tag saja untuk mencegah konflik duplikasi)
MAINTAINER := malnarchy
