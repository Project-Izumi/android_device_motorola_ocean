# Copyright 2026 Project Izumi
# SPDX-License-Identifier: Apache-2.0

# Keep Kasumi's device-specific hardware configuration and use Izumi branding.
KASUMI_BUILD_TYPE := vanilla
KASUMI_SHIP_LAWNCHAIR := false
KASUMI_SHIP_ADAWAY := false
WITH_SU := false
LINEAGE_BUILDTYPE := UNOFFICIAL

# Product inheritance is deferred. Set this before Kasumi expands PRODUCT_COPY_FILES.
TARGET_CUSTOM_BOOT_ANIMATION := vendor/izumi/media/bootanimation.zip

# The first product overlay wins when both provide default_wallpaper.
$(call inherit-product, vendor/izumi/config/common.mk)
$(call inherit-product, device/motorola/ocean/kasumi_ocean.mk)

LINEAGE_BUILDTYPE := UNOFFICIAL

PRODUCT_NAME := izumi_ocean
PRODUCT_DEVICE := ocean
PRODUCT_BRAND := motorola
PRODUCT_MANUFACTURER := motorola
PRODUCT_MODEL := moto g(7) power

PRODUCT_VERSION_MAJOR := 0
PRODUCT_VERSION_MINOR := 1
PRODUCT_VERSION_MAINTENANCE := 0
PRODUCT_VERSION_CODENAME := Konata

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.izumi.name=ProjectIzumi \
    ro.izumi.version=0.1-bringup

# Keep microG available as part of the ROM; do not bundle su.
PRODUCT_PACKAGES += \
    GmsCore \
    GsfProxy \
    FakeStore
