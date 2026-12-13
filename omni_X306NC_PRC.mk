#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# ==================== AOSP 底层继承 ====================
# 无论在什么环境下编译，64位核心配置都是必须的
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# ==================== 智能判断环境 ====================
# 如果源码树里有 omni 的目录（编译完整 ROM 时），则继承完整配置
ifneq ($(wildcard vendor/omni/config/common.mk),)
    $(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
    $(call inherit-product, vendor/omni/config/common.mk)
# 如果没有 omni 目录（在 GitHub Actions 编译最小化 TWRP/橙狐 时），则继承 TWRP 的配置
else
    $(call inherit-product, vendor/twrp/config/common.mk)
endif

# ==================== 继承设备本体配置 ====================
# 这里的路径必须和 Github 仓库路径一致
$(call inherit-product, device/lenovo/X306NC_PRC/device.mk)

# ==================== 设备基本信息 ====================
PRODUCT_DEVICE := X306NC_PRC
PRODUCT_NAME := omni_X306NC_PRC
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB-X306NC_PRC
PRODUCT_MANUFACTURER := lenovo

# ==================== 构建指纹与属性 ====================
PRODUCT_GMS_CLIENTID_BASE := android-lenovo-rvox

# 这串指纹是基于你出厂 Android 11 提取的，未来编译 AOSP 会用到
PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="full_amar_prc_lte_com-user 11 RP1A.200720.011 TB-X306NC_ release-keys"

BUILD_FINGERPRINT := None
