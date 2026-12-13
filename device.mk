#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/lenovo/X306NC_PRC

# ==================== 设备基本信息 ====================
PRODUCT_DEVICE := X306NC_PRC
PRODUCT_NAME := omni_X306NC_PRC
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo X306NC_PRC
PRODUCT_MANUFACTURER := Lenovo

# ==================== Recovery/TWRP 配置 ====================
# TWRP 主题和架构
TW_THEME := portrait_hdpi
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

# ==================== 动态分区 (Super) ====================
# MTK 设备使用 super 分区
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# ==================== fastbootd ====================
# MTK 设备拥有 fastbootd 模式
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.0-impl-mock

# ==================== Shipping API Level ====================
# 设备出厂 Android SDK (Android 11 = API 30)
PRODUCT_SHIPPING_API_LEVEL := 30

# ==================== Keymaster (MTK 专用) ====================
# MTK P22T 使用 Keymaster 3.0 或 4.0
PRODUCT_PACKAGES += \
    android.hardware.keymaster@3.0 \
    android.hardware.keymaster@4.0

PRODUCT_PROPERTY_OVERRIDES += \
    keymaster_ver=4.0 \
    ro.hardware.keymaster=3.0

# ==================== MTK 特定属性 ====================
PRODUCT_PROPERTY_OVERRIDES += \
    ro.mediatek.platform=MT6765 \
    ro.board.platform=mt6765 \
    ro.mediatek.chip_ver=S01 \
    ro.mediatek.version.release=alps-mp-r0.mp1 \
    ro.mediatek.version.branch=alps-mp-r0.mp1

# ==================== 存储和分区 ====================
# EMMC 存储
PRODUCT_PROPERTY_OVERRIDES += \
    ro.boot.slot_suffix= \
    ro.boot.dynamic_partitions=true

# ==================== 加密支持 (MTK FBE/FDE) ====================
# MTK 加密解密支持
PRODUCT_PACKAGES += \
    mtk_decrypt \
    mtk_decrypt_fbe

PRODUCT_PROPERTY_OVERRIDES += \
    ro.crypto.volume.filenames_mode=aes-256-cts \
    ro.crypto.fsck_options=-f

# ==================== SELinux ====================
# TWRP 临时禁用 SELinux
PRODUCT_PROPERTY_OVERRIDES += \
    ro.boot.selinux=permissive

# ==================== 显示/图形 ====================
# MTK 图形和显示
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=320 \
    ro.hardware.egl=mali \
    ro.hardware.gralloc=mali \
    ro.hardware.hwcomposer=mali

# ==================== 音频 ====================
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.audio.primary=mt6765

# ==================== 相机 ====================
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.camera=mt6765

# ==================== 传感器 ====================
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.sensors=mt6765

# ==================== 蓝牙/WiFi ====================
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.wifi=mt6765 \
    ro.hardware.bluetooth=mt6765

# ==================== 系统属性 (MTK 性能) ====================
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.dalvik.vm.lib.2=libart.so \
    dalvik.vm.isa.arm64.variant=cortex-a53 \
    dalvik.vm.isa.arm.variant=cortex-a53 \
    debug.hwui.renderer=skiagl

# ==================== 存储设备节点 ====================
# MTK 使用 by-name 节点
PRODUCT_PROPERTY_OVERRIDES += \
    ro.hardware.bootdevice=bootdevice

# ==================== USB 配置 ====================
PRODUCT_PROPERTY_OVERRIDES += \
    persist.sys.usb.config=mtp,adb \
    persist.sys.usb.config.extra=none

# ==================== TWRP 额外配置 ====================
# 如果使用 TWRP 需要添加
TW_EXTRA_LANGUAGES := true
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
TW_USE_TOOLBOX := true
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128

# ==================== 继承的配置 (Android 11 适配) ====================
# 继承 Android 11 的 64 位核心配置和语言包
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# ==================== 所有需要的包 ====================
PRODUCT_PACKAGES += \
    mke2fs \
    e2fsck \
    resize2fs \
    tune2fs \
    mount.exfat \
    fsck.exfat \
    mkfs.exfat \
    ntfsfix \
    ntfs-3g

# 强制拷贝预编译 dtb 到输出目录
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/prebuilt/dtb.img:$(PRODUCT_OUT)/dtb.img
