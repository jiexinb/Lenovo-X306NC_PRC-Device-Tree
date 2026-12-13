#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# 继承 64 位核心配置
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# 智能判断：如果有 omni 源码，就继承 AOSP 的 telephony；否则继承 TWRP
ifneq ($(wildcard vendor/omni/config/common.mk),)
    $(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
    $(call inherit-product, vendor/omni/config/common.mk)
else
    $(call inherit-product, vendor/twrp/config/common.mk)
endif

# 继承设备配置
$(call inherit-product, device/lenovo/X306NC_PRC/device.mk)

PRODUCT_DEVICE := X306NC_PRC
PRODUCT_NAME := omni_X306NC_PRC
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB-X306NC_PRC
PRODUCT_MANUFACTURER := lenovo

PRODUCT_GMS_CLIENTID_BASE := android-lenovo-rvox

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="full_amar_prc_lte_com-user 11 RP1A.200720.011 TB-X306NC_ release-keys"

BUILD_FINGERPRINT := None
