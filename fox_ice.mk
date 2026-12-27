# OrangeFox maintainer - this will be shown on about screen
OF_MAINTAINER=github.com/malnarchy
FOX_VANILLA_BUILD=1

# Target device assert (match TARGET_OTA_ASSERT_DEVICE)
FOX_TARGET_DEVICES := ice,snow
FOX_MAINTAINER_PATCH_VERSION := $(shell date +"%Y%m%d")

# Screen settings (720x1600 HD+, waterdrop notch)
OF_SCREEN_H := 2400
OF_STATUS_H := 80
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_ALLOW_DISABLE_NAVBAR := 0
# Clock position: 1 = Left & Right
OF_CLOCK_POS := 1

# MIUI & Custom ROMs
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_DEFAULT_KEYMASTER_VERSION := 4.1

# A/B partitioning (recovery-as-boot)
FOX_VIRTUAL_AB_DEVICE=1
OF_ENABLE_ALL_PARTITION_TOOLS := 1

# Flashlight & LEDs (symlink dibuat di init.recovery.mt6761.rc)
OF_FLASHLIGHT_ENABLE := 1
OF_FL_PATH1 := /tmp/flashlight
OF_USE_GREEN_LED := 0

# Remove the loop block errors after flashing ZIPs (Workaround)
OF_LOOP_DEVICE_ERRORS_TO_LOG := 1

# Security (Disables MTP & ADB during password prompt)
OF_ADVANCED_SECURITY := 1

# Ensure that /sdcard is bind-unmounted before f2fs data repair or format
OF_UNBIND_SDCARD_F2FS := 1

# Number of list options before scrollbar creation
OF_OPTIONS_LIST_NUM := 6

# Use legacy code to fix quirky clock issues
OF_USE_LEGACY_TIME_FIXUP := 1
