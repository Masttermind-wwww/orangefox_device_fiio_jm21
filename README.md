# orangefox_device_fiio_jm21

Warning: if you flash this recovery - you take all the risks of bricking your device, either way recovery by itself would not brick your device

Compressed ramdisk limit:

This device has limit of compressed ramdisk around 30 000 000 bytes

Probably useful link:

https://github.com/SHIFTPHONES/android_bootable_bootloader_edk2/blob/sos-3.x/QcomModulePkg/Library/BootLib/BootLinux.c#L2443-L2539

Device does not support gzip compression even if it compresses size better so thats not solution

Btw,ramdisk itself can be more than 30 000 000 bytes but its compressed size is the limit

If there is solution - I will continue to develop it but  if there is no solution - possibly I have finished my work on that  project

UPD 12/13/26: I have found ways to reduce size of the compressed ramdisk so there would be working recovery with decrypt function! Possible to get up to -10mb!
