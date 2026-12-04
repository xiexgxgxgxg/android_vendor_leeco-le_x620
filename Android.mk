LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),le_x620)

# Some ARM blobs import LIBC_PRIVATE symbols. Give the ELF checker the full
# Bionic library as well as the public API stub used by the platform build.

include $(CLEAR_VARS)
LOCAL_MODULE := libion_mtk
LOCAL_SHARED_LIBRARIES := libion liblog libc++
LOCAL_SRC_FILES_64 := system/lib64/libion_mtk.so
LOCAL_SRC_FILES_32 := system/lib/libion_mtk.so
LOCAL_MULTILIB := both
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libbwc
LOCAL_SRC_FILES_32 := system/lib/libbwc.so
LOCAL_SRC_FILES_64 := system/lib64/libbwc.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := libcutils liblog libnetutils libutils libbinder libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libm4u
LOCAL_SRC_FILES_32 := system/lib/libm4u.so
LOCAL_SRC_FILES_64 := system/lib64/libm4u.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := libcutils liblog libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libmtk_drvb
LOCAL_SRC_FILES_32 := system/lib/libmtk_drvb.so
LOCAL_SRC_FILES_64 := system/lib64/libmtk_drvb.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := liblog libcutils libutils libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libpq_prot
# Preserve the load segment offsets in the patched vendor binary.
LOCAL_STRIP_MODULE := false
LOCAL_SRC_FILES_32 := system/lib/libpq_prot.so
LOCAL_SRC_FILES_64 := system/lib64/libpq_prot.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := liblog libmtk_symbols libutils libcutils libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libpqservice
# Preserve the load segment offsets in the patched vendor binary.
LOCAL_STRIP_MODULE := false
LOCAL_SRC_FILES_32 := system/lib/libpqservice.so
LOCAL_SRC_FILES_64 := system/lib64/libpqservice.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := libmtk_symbols libutils libcutils libbinder libpq_prot libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libvcodec_oal
LOCAL_SRC_FILES_32 := system/lib/libvcodec_oal.so
LOCAL_MULTILIB := 32
LOCAL_SHARED_LIBRARIES := libstdc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libvcodec_utility
LOCAL_SRC_FILES_32 := system/lib/libvcodec_utility.so
LOCAL_SRC_FILES_64 := system/lib64/libvcodec_utility.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := liblog libcutils libbwc libm4u libion libion_mtk libmtk_drvb libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libmp4enc_sa.ca7
LOCAL_SRC_FILES_32 := system/lib/libmp4enc_sa.ca7.so
LOCAL_MULTILIB := 32
LOCAL_SHARED_LIBRARIES := libc.bootstrap libcutils liblog libvcodec_utility libvcodec_oal libstdc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libvp8dec_sa.ca7
LOCAL_SRC_FILES_32 := system/vendor/lib/libvp8dec_sa.ca7.so
LOCAL_MULTILIB := 32
LOCAL_MODULE_PATH_32 := $(TARGET_OUT_VENDOR)/lib
LOCAL_SHARED_LIBRARIES := libc.bootstrap libcutils liblog libvcodec_oal libstdc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libvc1dec_sa.ca7
LOCAL_SRC_FILES_32 := system/vendor/lib/libvc1dec_sa.ca7.so
LOCAL_MULTILIB := 32
LOCAL_MODULE_PATH_32 := $(TARGET_OUT_VENDOR)/lib
LOCAL_SHARED_LIBRARIES := libc.bootstrap libcutils liblog libvcodec_oal libvcodec_utility libstdc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libvcodecdrv
LOCAL_SRC_FILES_32 := system/lib/libvcodecdrv.so
LOCAL_SRC_FILES_64 := system/lib64/libvcodecdrv.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := libcutils liblog libvcodec_utility libmtk_drvb libc++
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap libvcodec_oal libmp4enc_sa.ca7 libvp8dec_sa.ca7 libvc1dec_sa.ca7
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libdpframework
LOCAL_SRC_FILES_32 := system/lib/libdpframework.so
LOCAL_SRC_FILES_64 := system/lib64/libdpframework.so
LOCAL_MULTILIB := both
LOCAL_SHARED_LIBRARIES := liblog libutils libion libm4u libcutils libsync libion_mtk libbinder libgralloc_extra libpqservice libpq_prot libvcodecdrv libc++
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_SHARED_LIBRARIES_32 := libc.bootstrap
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := LetvRemoteControl_preinstall
LOCAL_SRC_FILES := app/LetvRemoteControl_preinstall/LetvRemoteControl_preinstall.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := .apk
LOCAL_CERTIFICATE := PRESIGNED
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := UEIQuicksetSDKLeTV
LOCAL_SRC_FILES := app/UEIQuicksetSDKLeTV/UEIQuicksetSDKLeTV.apk
LOCAL_MODULE_CLASS := APPS
LOCAL_MODULE_SUFFIX := .apk
LOCAL_CERTIFICATE := PRESIGNED
include $(BUILD_PREBUILT)


endif
