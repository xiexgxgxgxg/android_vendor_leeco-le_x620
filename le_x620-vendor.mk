# Live wallpaper packages
PRODUCT_PACKAGES := \
    LiveWallpapers \
    LiveWallpapersPicker \
    librs_jni

# Pick up overlay for features that depend on non-open-source files
DEVICE_PACKAGE_OVERLAYS := vendor/leeco/le_x620/overlay

$(call inherit-product, vendor/leeco/le_x620/le_x620-vendor-blobs.mk)
