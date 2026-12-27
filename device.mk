#
# Copyright (C) 2026 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/ice

# API Level (Android 12 / 12.1)
PRODUCT_SHIPPING_API_LEVEL := 31

# Dynamic Partitions & Virtual A/B
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_SUPER_PARTITION := false
ENABLE_VIRTUAL_AB := true
AB_OTA_UPDATER := true

# Jika manifest PBRP tidak memiliki virtual_ab_ota.mk, hapus baris inherit ini
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Boot Control HAL & Virtual A/B Tools
PRODUCT_PACKAGES += \
    android.hardware.boot@1.2-mtkimpl \
    android.hardware.boot@1.2-service \
    bootctrl.mt6761 \
    mtk_plpath_utils \
    mtk_plpath_utils.recovery \
    update_engine \
    update_engine_sideload \
    update_verifier \
    otapreopt_script \
    checkpoint_gc

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd

# Health HAL
PRODUCT_PACKAGES += \
    android.hardware.health@2.1 \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service

# Keymaster, Keystore2, Keymint & Gatekeeper (FBE / Beanpod TEE)
# Catatan: relink library tetap didefinisikan di BoardConfig.mk
PRODUCT_PACKAGES += \
    android.hardware.keymaster@4.1 \
    android.system.keystore2 \
    android.hardware.security.keymint \
    android.hardware.security.secureclock \
    android.hardware.security.sharedsecret \
    android.hardware.gatekeeper@1.0 \
    android.hardware.gatekeeper@1.0-impl

# Default properties (USB ConfigFS & ADB untuk recovery)
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=0 \
    ro.debuggable=1 \
    sys.usb.configfs=1
