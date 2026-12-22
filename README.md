# orangefox_device_fiio_jm21

Warning: if you flash this recovery - you take all the risks of bricking your device, developer is not responsible for any problems occurred by using this recovery

Compressed ramdisk limit "situation":

This device has limit of compressed ramdisk around 30 000 000 bytes

Device does not support gzip compression even if it compresses size better so thats not solution

Btw,ramdisk itself can be more than 30 000 000 bytes but its compressed size is the limit

If there is solution - I will continue to develop it but  if there is no solution - possibly I have finished my work on that  project

Probably useful link:

https://github.com/SHIFTPHONES/android_bootable_bootloader_edk2/blob/sos-3.x/QcomModulePkg/Library/BootLib/BootLinux.c#L2443-L2539

UPD 12/13/26: I have found ways to reduce size of the compressed ramdisk so there would be working recovery with decrypt function! Possible to get up to -10mb!

UPD 12/22/26: I have found https://github.com/Lannamokia/jm21-orangefox - recovery with working decryption, I have not tested it, only reviewed the code, it definitely took a lot of time and effort to bring recovery to life, so my repo is no more needed, Im archiving it, thanks for those who downloaded it, it was pretty interesting to work on this recovery
