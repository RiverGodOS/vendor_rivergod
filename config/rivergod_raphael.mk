# RiverGod OS - Xiaomi Mi 9T Pro (raphael)

# Inherit RiverGod common
$(call inherit-product, vendor/rivergod/config/common.mk)

# Inherit device tree
$(call inherit-product, device/xiaomi/raphael/device.mk)

# Device identifiers
PRODUCT_NAME := rivergod_raphael
PRODUCT_DEVICE := raphael
PRODUCT_BRAND := RiverGod
PRODUCT_MODEL := RiverGod OS (Mi 9T Pro)
PRODUCT_MANUFACTURER := RiverGod

# Fingerprint - используем stock для совместимости SafetyNet
BUILD_FINGERPRINT := Xiaomi/raphael/raphael:13/TKQ1.221114.001/V14.0.4.0.TFKMIXM:user/release-keys

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="rivergod_raphael-userdebug 13 RiverGodOS-1.0-Frost $(shell date +%Y%m%d) dev-keys"

# RiverGod version tag
RIVERGOD_BUILD_TYPE := OFFICIAL
