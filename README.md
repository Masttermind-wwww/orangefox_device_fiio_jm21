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

Few more words

About https://github.com/Lannamokia/jm21-orangefox: there are so many unexpected changes, author did TREMENDOUS work, just look what he did, thats too cool; 

I have compared orangefox repos of similar devices as our bengal but ofrp device tree there was TOO EASY and TOO ORDINARY

JM21 realization is much harder definitely, just look device tree https://github.com/Lannamokia/jm21-orangefox CHANGES ARE NOT OBVIOUS 

One more thing:

Found repo https://github.com/ocnaibill/jm21-tree - author did TREMENDOUS work too

What about recovery: funny thing is we both did the same work about recovery and our achievements are the same and we both stopped working on decryption cause it was too hard, we both figured out to mount /vendor for decrypt chain both found out mtp breaks usb and both reproduced the same decypt chain: qseecomd QSEE keymint-qti keystore2 worked but selinux and init brought errors

Just funny how I published recovery with the same progress on October 23rd and author published his repo on October 24th again with the same recovery progress

So

I will upload old logs and files of my work and archive my repo
