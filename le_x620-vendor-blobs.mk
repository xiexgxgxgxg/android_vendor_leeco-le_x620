# Install the MediaTek prebuilts through their Android.mk modules.
PRODUCT_PACKAGES += libdpframework libion_mtk

# Runtime dependencies of the copied Mali and display prebuilts.
PRODUCT_PACKAGES += libutilscallstack libmtk_gralloc_compat libmtk_region_compat

# The HIDL Keymaster adapter loads the original Trustonic HAL from /vendor.
PRODUCT_COPY_FILES += \
    vendor/leeco/le_x620/system/lib64/hw/keystore.mt6797.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/keystore.mt6797.so \
    vendor/leeco/le_x620/system/lib64/libMcClient.so:$(TARGET_COPY_OUT_VENDOR)/lib64/libMcClient.so

# Restrict the EUI plug-in loader to its matching legacy ABI.
PRODUCT_COPY_FILES += vendor/leeco/le_x620/system/vendor/lib/mediadrm/libwvdrmengine.so:$(TARGET_COPY_OUT_VENDOR)/lib/x620/mediadrm/libwvdrmengine.so

# Retain the stock IR fallback for older device trees.
PRODUCT_COPY_FILES += vendor/leeco/le_x620/system/lib64/hw/consumerir.mt6797.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/consumerir.mt6797.so

# The vendor lights service loads the stock MT6797 module.
PRODUCT_COPY_FILES += vendor/leeco/le_x620/system/lib64/hw/lights.mt6797.so:$(TARGET_COPY_OUT_VENDOR)/lib64/hw/lights.mt6797.so

# These files are installed by Android 11 or by the modules in Android.mk.
x620_module_files := \
    system/bin/netd \
    system/bin/swapoff \
    system/bin/swapon \
    system/etc/bluetooth/bt_did.conf \
    system/etc/bluetooth/bt_stack.conf \
    system/etc/clatd.conf \
    system/lib/libaudiopolicymanager.so \
    system/lib/libbwc.so \
    system/lib/libcurl.so \
    system/lib/libdpframework.so \
    system/lib/libgralloc_extra.so \
    system/lib/libion_mtk.so \
    system/lib/libm.so \
    system/lib/libm4u.so \
    system/lib/libmp4enc_sa.ca7.so \
    system/lib/libmtk_drvb.so \
    system/lib/libpq_prot.so \
    system/lib/libpqservice.so \
    system/lib/libtinyalsa.so \
    system/lib/libtinycompress.so \
    system/lib/libvcodec_oal.so \
    system/lib/libvcodec_utility.so \
    system/lib/libvcodecdrv.so \
    system/lib64/libOpenMAXAL.so \
    system/lib64/libOpenSLES.so \
    system/lib64/libaudiopolicymanager.so \
    system/lib64/libbwc.so \
    system/lib64/libcamera_metadata.so \
    system/lib64/libcurl.so \
    system/lib64/libdpframework.so \
    system/lib64/libgralloc_extra.so \
    system/lib64/libion_mtk.so \
    system/lib64/liblogwrap.so \
    system/lib64/libm4u.so \
    system/lib64/libmtk_drvb.so \
    system/lib64/libpq_prot.so \
    system/lib64/libpqservice.so \
    system/lib64/libtinyalsa.so \
    system/lib64/libvcodec_utility.so \
    system/lib64/libvcodecdrv.so \
    system/usr/keylayout/AVRCP.kl \
    system/vendor/lib/libvc1dec_sa.ca7.so \
    system/vendor/lib/libvp8dec_sa.ca7.so \
    system/vendor/lib/mediadrm/libwvdrmengine.so \
    system/vendor/lib/mediadrm/libdrmclearkeyplugin.so \
    system/vendor/lib/mediadrm/libmockdrmcryptoplugin.so \
    system/vendor/lib64/mediadrm/libdrmclearkeyplugin.so \
    system/vendor/lib64/mediadrm/libmockdrmcryptoplugin.so

PRODUCT_COPY_FILES += $(filter-out $(addprefix %:,$(x620_module_files)), \
    $(call find-copy-subdir-files,*,vendor/leeco/le_x620/system,system))
