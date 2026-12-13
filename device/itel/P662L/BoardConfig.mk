
DEVICE_PATH := device/itel/P662L

TARGET_BOARD_PLATFORM := sp9863a
TARGET_BOOTLOADER_BOARD_NAME := P662L

# 64-bit kernel dan arsitektur utama
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_VARIANT := generic
TARGET_CPU_ABI := arm64-v8a

# ABI sekunder 32-bit
TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
# Prebuilt stock kernel and DTB

BOARD_KERNEL_IMAGE_NAME := Image
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image

TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img

# Vendor boot header v4
BOARD_PAGE_SIZE := 4096
BOARD_DTB_OFFSET := 0x01f00000

BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_PAGE_SIZE)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
BOARD_BOOT_HEADER_VERSION := 4

BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := true
# Device has no dedicated recovery partition
TARGET_NO_RECOVERY := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true

# TWRP vendor boot support
TW_HAS_NO_RECOVERY_PARTITION := true
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864

# GSI AVB keys
# BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true

# Recovery kernel modules
RECOVERY_MODULES_DIR := $(DEVICE_PATH)/prebuilt/modules

BOARD_RECOVERY_KERNEL_MODULES := \
    $(RECOVERY_MODULES_DIR)/sdhci-sprd.ko \
    $(RECOVERY_MODULES_DIR)/mmc_hsq.ko \
    $(RECOVERY_MODULES_DIR)/mmc_swcq.ko \
    $(RECOVERY_MODULES_DIR)/tran_hwinfo.ko \
    $(RECOVERY_MODULES_DIR)/trusty-ipc.ko \
    $(RECOVERY_MODULES_DIR)/transsion_bias_voltage.ko \
    $(RECOVERY_MODULES_DIR)/unisoc-iommu.ko \
    $(RECOVERY_MODULES_DIR)/pinctrl-sprd.ko \
    $(RECOVERY_MODULES_DIR)/pinctrl-sprd-sharkl3.ko \
    $(RECOVERY_MODULES_DIR)/sprd-gsp.ko \
    $(RECOVERY_MODULES_DIR)/sprd-drm.ko \
    $(RECOVERY_MODULES_DIR)/sprd_systimer.ko \
    $(RECOVERY_MODULES_DIR)/sprd_power_manager.ko \
    $(RECOVERY_MODULES_DIR)/sipc-core.ko \
    $(RECOVERY_MODULES_DIR)/kfifo_buf.ko \
    $(RECOVERY_MODULES_DIR)/sensorhub.ko \
    $(RECOVERY_MODULES_DIR)/adaptive-ts.ko

BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(BOARD_RECOVERY_KERNEL_MODULES)
