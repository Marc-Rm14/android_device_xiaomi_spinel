PRODUCT_RELEASE_NAME := spinel

DEVICE_PATH := device/xiaomi/$(PRODUCT_RELEASE_NAME)

# Inherit from hardware-specific part of the product configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

$(call inherit-product, $(DEVICE_PATH)/fox_spinel.mk)

# $(call inherit-product-if-exists, $(DEVICE_PATH)/fox_$(PRODUCT_RELEASE_NAME).mk)

$(call inherit-product, vendor/twrp/config/common.mk)


# Recovery-only builds for spinel do not ship a usable prebuilt kernel image,
# so the default OTA kernel VINTF check cannot extract release/config metadata.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false


PRODUCT_TARGET_VNDK_VERSION := 36
PRODUCT_SHIPPING_API_LEVEL := 35


PRODUCT_DEVICE := spinel
PRODUCT_NAME := twrp_spinel
PRODUCT_BRAND := Redmi
PRODUCT_MODEL := 2510DRA23L
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_RELEASE_NAME := Redmi Note 15 4G
