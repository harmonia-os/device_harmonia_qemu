# Harmonia OS on QEMU (x86_64): board configuration.
# QEMU boots the kernel and ramdisk directly; scripts/run-qemu.sh lays
# system.img and userdata.img out on a GPT disk.

DEVICE_PATH := device/harmonia/qemu
TARGET_ARCH := x86_64

BOARD_FLASH_BLOCK_SIZE := 4096

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 536870912
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_PARTITION_SIZE := 268435456
