DEVICE_PATH                                  := device/qualcomm/bengal515
TW_DEFAULT_LANGUAGE                          := en
TW_EXTRA_LANGUAGES                           :=

#
TW_DEVICE_VERSION                            := Q42.0.10

# Prebuilt vendor ELF files
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Minimal manifest
# ALLOW_MISSING_DEPENDENCIES := true

# Display rotation modern
TW_ROTATION                                  := 180
# Touchscreen rotation
RECOVERY_TOUCHSCREEN_FLIP_X                  := true
RECOVERY_TOUCHSCREEN_FLIP_Y                  := true

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME                 := bengal
TARGET_NO_BOOTLOADER                         := true

# Fastbootd
TW_INCLUDE_FASTBOOTD                         := true

# USB/ADB
TW_EXCLUDE_MTP                               := true
TW_EXCLUDE_DEFAULT_USB_INIT                  := true

# Encryption
###TW_INCLUDE_CRYPTO                            := true
###TW_INCLUDE_CRYPTO_FBE                        := true
###TW_INCLUDE_FBE_METADATA_DECRYPT              := true

# Filesystem encryption
TW_USE_FSCRYPT_POLICY                        := 2
BOARD_USES_METADATA_PARTITION                := true

# Qualcomm FBE backend
###BOARD_USES_QCOM_DECRYPTION                  := true
###BOARD_USES_QCOM_FBE_DECRYPTION              := true

# Dynamic partition diagnostics/tools
TW_INCLUDE_LIBLP                             := true
TW_INCLUDE_LPDUMP                            := true
TW_INCLUDE_LPTOOLS                           := true
OF_ENABLE_LPTOOLS                            := 1
OF_USE_DMCTL                                 := 1
TARGET_RECOVERY_DEVICE_MODULES               += lptools

# Partitions
BOARD_BOOTIMAGE_PARTITION_SIZE               := 100663296
BOARD_RECOVERYIMAGE_PARTITION_SIZE           := 104857600
BOARD_HAS_LARGE_FILESYSTEM                   := true
#BOARD_SYSTEMIMAGE_PARTITION_TYPE             := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE           := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE         := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE           := ext4
TARGET_COPY_OUT_VENDOR                       := vendor
BOARD_SUPER_PARTITION_SIZE                   := 5371461632
BOARD_SUPER_PARTITION_GROUPS                 := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE            := 5367267328
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST  := \
    system \
    system_ext \
    vendor \
    vendor_dlkm \
    product \
    odm

# A/B
AB_OTA_UPDATER                               := true
OF_AB_DEVICE_WITH_RECOVERY_PARTITION         := 1
OF_NO_REFLASH_CURRENT_ORANGEFOX              := 1
AB_OTA_PARTITIONS                            += \
    system \
    system_ext \
    system_dlkm \
    vendor \
    vendor_dlkm \
    product \
    odm

# Platform
TARGET_BOARD_PLATFORM                        := bengal

# Recovery
TARGET_RECOVERY_PIXEL_FORMAT                 := RGBX_8888
TARGET_USERIMAGES_USE_EXT4                   := true
TARGET_USERIMAGES_USE_F2FS                   := true
TARGET_RECOVERY_FSTAB                        := $(DEVICE_PATH)/recovery/root/system/etc/recovery.fstab

# Recovery Configuration
TW_THEME                                     := portrait_hdpi
TW_INCLUDE_LIBRESETPROP                      := true
TW_INCLUDE_RESETPROP                         := true
TWRP_EVENT_LOGGING                           := true
TWRP_INCLUDE_LOGCAT                          := true
TARGET_USES_LOGD                             := true
TW_INPUT_BLACKLIST                           := "hbtp_vm"
TW_USE_TOOLBOX                               := true
TW_INCLUDE_REPACKTOOLS                       := true
TARGET_SCREEN_WIDTH                          := 750
TARGET_SCREEN_HEIGHT                         := 1334
TW_MAX_BRIGHTNESS                            := 255
DISABLE_ARTIFACT_PATH_REQUIREMENTS           := true
BOARD_USES_GENERIC_KERNEL_IMAGE              := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE     := true
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT       := true
BOARD_RAMDISK_USE_LZ4                        := true
TW_NO_HAPTICS                                := true
TW_USE_LEGACY_BATTERY_SERVICES               := true

# Stock JM21 security patch levels
PLATFORM_SECURITY_PATCH := 2023-02-05
VENDOR_SECURITY_PATCH   := 2023-02-05

# Architecture
TARGET_ARCH                                  := arm64
TARGET_ARCH_VARIANT                          := armv8-a
TARGET_CPU_ABI                               := arm64-v8a
TARGET_CPU_ABI2                              :=
TARGET_CPU_VARIANT                           := generic
TARGET_CPU_VARIANT_RUNTIME                   := generic
TARGET_2ND_ARCH                              := arm
TARGET_2ND_ARCH_VARIANT                      := armv7-a-neon
TARGET_2ND_CPU_ABI                           := armeabi-v7a
TARGET_2ND_CPU_ABI2                          := armeabi
TARGET_2ND_CPU_VARIANT                       := generic
TARGET_2ND_CPU_VARIANT_RUNTIME               := cortex-a9

# Kernel
#BOARD_BOOTIMG_HEADER_VERSION                 := 4
#BOARD_MKBOOTIMG_ARGS                         += --header_version $(BOARD_BOOTIMG_HEADER_VERSION)
BOARD_BOOT_HEADER_VERSION                    := 4
BOARD_MKBOOTIMG_ARGS                         += --header_version $(BOARD_BOOT_HEADER_VERSION)
#BOARD_KERNEL_IMAGE_NAME                      := Image
#TARGET_KERNEL_CONFIG                         := bengal515_defconfig
#TARGET_KERNEL_SOURCE                         := kernel/qualcomm/bengal515
TARGET_NO_KERNEL_OVERRIDE                    := true

# Kernel - prebuilt
#TARGET_FORCE_PREBUILT_KERNEL                 := true
#ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
#TARGET_PREBUILT_KERNEL                       := $(DEVICE_PATH)/prebuilt/kernel
#endif

# APEX
OVERRIDE_TARGET_FLATTEN_APEX                 := true

# OLD

# Qualcomm FBE backend
###BOARD_USES_QCOM_DECRYPTION := true
###BOARD_USES_QCOM_FBE_DECRYPTION := true#this flag automatically turns on BOARD_USES_QCOM_DECRYPTION := true
# OrangeFox flags
###OF_DEFAULT_KEYMASTER_VERSION := 4.0
# Security patch level
#####VENDOR_SECURITY_PATCH     := 2021-08-01
#####BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3758096384
###TW_FORCE_KEYMASTER_VER := true
###OF_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO := 1
###OF_ENABLE_ALL_PARTITION_TOOLS := 1
###OF_ENABLE_LPTOOLS              := 1#OF flag checks external/lptools/Android.bp and turns on TW_INCLUDE_LPTOOLS := true so probably TW_INCLUDE_LPTOOLS by itself forces to turn it on
# Hack: prevent anti rollback
#PLATFORM_SECURITY_PATCH                      := 2099-12-31
#VENDOR_SECURITY_PATCH                        := 2099-12-31
#PLATFORM_VERSION                             := 16.1.0


# Consider for the future builds - CHOOSE CAREFULLY

#####TARGET_RECOVERY_DEVICE_MODULES
#####TW_RECOVERY_ADDITIONAL_RELINK_LIBRARY_FILES
#####OF_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO
#####OF_LOOP_DEVICE_ERRORS_TO_LOG
#####TW_CRYPTO_USE_SYSTEM_VOLD := qseecomd#future plan to enable if needed but it requires TW_INCLUDE_CRYPTO := true so it will bootloop eventually + init.recovery.vold_decrypt.qseecomd.rc is needed or automatically will be enabled
#####OF_FBE_METADATA_MOUNT_IGNORE#to hide error but not needed
#####OF_IGNORE_LOGICAL_MOUNT_ERRORS#no need again
#####OF_SKIP_FBE_DECRYPTION#again to skip necessary steps we need
#####OF_NO_KEYMASTER_VER_4X#maybe useful to step aside legacy decrypt
#####OF_FORCE_USE_RECOVERY_FSTAB#maybe for diagnostics
#####OF_ENABLE_ALL_PARTITION_TOOLS#=TW_ENABLE_ALL_PARTITION_TOOLS and automatically turns on OF_ENABLE_LPTOOLS := 1
#####TARGET_PROVIDES_KEYMASTER := true
#####TARGET_HW_DISK_ENCRYPTION := true
#####TW_INCLUDE_CRYPTO := true
#####TW_CRYPTO_USE_SYSTEM_VOLD := qseecomd
#####TARGET_KEYMASTER_WAIT_FOR_QSEE := true#does not exist in ofrp_12.1
#####BOARD_ROOT_EXTRA_FOLDERS += metadata
#####OF_DEVICE_WITHOUT_PERSIST := false#/0#never turn on 1 or true casuse device has persist partition
#####BOARD_USES_QCOM_HARDWARE := true
#####QCOM_BOARD_PLATFORMS += bengal
#####TW_INCLUDE_CRYPTO
#####TW_INCLUDE_CRYPTO_FBE
#####TW_INCLUDE_FBE_METADATA_DECRYPT
#####BOARD_ROOT_EXTRA_FOLDERS += metadata - above there is BOARD_USES_METADATA_PARTITION := true correct
#####BOARD_METADATAIMAGE_FILE_SYSTEM_TYPE := f2fs
#####TARGET_RECOVERY_FSTAB := device/qcom/bengal_515/recovery_AB_dynamic_partition.fstab
#####TARGET_USES_QCOM_BSP := true
#####TARGET_USES_64_BIT_BINDER := true
#####TARGET_SUPPORTS_64_BIT_APPS := true
#####BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := ext4
#####BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
#####TARGET_COPY_OUT_SYSTEM_EXT := system_ext
#####TARGET_COPY_OUT_PRODUCT := product
#####SOONG_CONFIG_NAMESPACES += ufsbsg
#####SOONG_CONFIG_ufsbsg += ufsframework
#####SOONG_CONFIG_ufsbsg_ufsframework := bsg
#####TW_PREPARE_DATA_MEDIA_EARLY := true
#####BOARD_SUPPRESS_SECURE_ERASE := true
#####FOX_USE_DMSETUP := 1
#####OF_ENABLE_ALL_PARTITION_TOOLS := 1
#####TW_ENABLE_ALL_PARTITION_TOOLS := true
#####OF_NO_RELOAD_AFTER_DECRYPTION
#####OF_FIX_DECRYPTION_ON_DATA_MEDIA
#####BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST
#####BOARD_QTI_DYNAMIC_PARTITIONS_SIZE
#####BOARD_QUALCOMM_DYNAMIC_PARTITIONS_PARTITION_LIST
#####BOARD_QUALCOMM_DYNAMIC_PARTITIONS_SIZE
#####TW_INCLUDE_FASTBOOTD := true
