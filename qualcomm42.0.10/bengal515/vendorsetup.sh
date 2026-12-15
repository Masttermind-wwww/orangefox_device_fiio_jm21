# OrangeFox settings on external MicroSD
export FOX_SETTINGS_ROOT_DIRECTORY=/sdcard1

# Q42.0.2 - Native KeyMint V2 / FBE development

# Disable experimental size optimizations
unset FOX_REMOVE_AAPT
unset FOX_EXCLUDE_NANO_EDITOR
unset FOX_COMPRESS_EXECUTABLES
unset FOX_DRASTIC_SIZE_REDUCTION
unset FOX_EXTREME_SIZE_REDUCTION

# Preserve full OrangeFox functionality
unset FOX_VANILLA_BUILD
unset OF_VANILLA_BUILD

# Disable custom ramdisk modifications
unset FOX_LOCAL_CALLBACK_SCRIPT

# Do not skip FBE decryption
unset OF_SKIP_FBE_DECRYPTION
unset OF_SKIP_FBE_DECRYPTION_SDKVERSION


export FOX_REMOVE_AAPT=1
export FOX_EXCLUDE_NANO_EDITOR=1
