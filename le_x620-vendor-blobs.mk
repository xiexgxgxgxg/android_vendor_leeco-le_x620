# Install the MediaTek prebuilts through their Android.mk modules.
PRODUCT_PACKAGES += libdpframework libion_mtk

# Android 11 supplies these platform binaries, libraries and configuration files.
x620_platform_files := \
    system/bin/netd \
    system/bin/swapoff \
    system/bin/swapon \
    system/etc/bluetooth/bt_did.conf \
    system/etc/bluetooth/bt_stack.conf \
    system/etc/clatd.conf \
    system/lib/libaudiopolicymanager.so \
    system/lib/libccci_util.so \
    system/lib/libcurl.so \
    system/lib/libdpframework.so \
    system/lib/libgralloc_extra.so \
    system/lib/libion_mtk.so \
    system/lib/libm.so \
    system/lib/libtinyalsa.so \
    system/lib/libtinycompress.so \
    system/lib64/libOpenMAXAL.so \
    system/lib64/libOpenSLES.so \
    system/lib64/libaudiopolicymanager.so \
    system/lib64/libcamera_metadata.so \
    system/lib64/libccci_util.so \
    system/lib64/libcurl.so \
    system/lib64/libdpframework.so \
    system/lib64/libgralloc_extra.so \
    system/lib64/libion_mtk.so \
    system/lib64/liblogwrap.so \
    system/lib64/libtinyalsa.so \
    system/usr/keylayout/AVRCP.kl \
    system/vendor/lib/mediadrm/libdrmclearkeyplugin.so \
    system/vendor/lib/mediadrm/libmockdrmcryptoplugin.so \
    system/vendor/lib64/mediadrm/libdrmclearkeyplugin.so \
    system/vendor/lib64/mediadrm/libmockdrmcryptoplugin.so

PRODUCT_COPY_FILES += $(filter-out $(addprefix %:,$(x620_platform_files)), \
    $(call find-copy-subdir-files,*,vendor/leeco/le_x620/system,system))
