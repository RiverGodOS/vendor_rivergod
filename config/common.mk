# RiverGod OS - Common Configuration
# Based on AOSP Android 13

RIVERGOD_VERSION_MAJOR    := 1
RIVERGOD_VERSION_MINOR    := 0
RIVERGOD_VERSION_CODENAME := Frost
RIVERGOD_BUILD_TYPE       := UNOFFICIAL
RIVERGOD_VERSION          := $(RIVERGOD_VERSION_MAJOR).$(RIVERGOD_VERSION_MINOR)-$(RIVERGOD_VERSION_CODENAME)-$(RIVERGOD_BUILD_TYPE)

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.rivergod.version=$(RIVERGOD_VERSION) \
    ro.rivergod.codename=$(RIVERGOD_VERSION_CODENAME) \
    ro.rivergod.build.type=$(RIVERGOD_BUILD_TYPE) \
    ro.rivergod.device=$(TARGET_DEVICE) \
    ro.rivergod.build.version_code=1

# Branding
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.build.display.id=RiverGodOS-$(RIVERGOD_VERSION)-$(TARGET_DEVICE) \
    ro.product.system.brand=RiverGod \
    ro.product.system.manufacturer=RiverGod

# ── Дегуглирование ───────────────────────────────────────────────────────────
PRODUCT_PACKAGES_OVERRIDES := \
    GoogleServicesFramework \
    GoogleLoginService \
    GoogleBackupTransport \
    Phonesky \
    GmsCore \
    GoogleContacts \
    GoogleDialer \
    GoogleCamera \
    YouTube \
    Maps \
    Chrome \
    LatinIME

PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.setupwizard.mode=DISABLED \
    ro.com.google.clientidbase=android-rivergod

# ── Приложения RiverGod OS ───────────────────────────────────────────────────
PRODUCT_PACKAGES += \
    RiverGodLauncher \
    RiverGodSettings \
    RiverGodSystemUI \
    RiverGodInstaller \
    RiverGodStore \
    RiverGodBrowser \
    RiverGodKeyboard \
    RiverGodDialer \
    RiverGodCalculator \
    RiverGodClock \
    RiverGodRecovery \
    RiverGodOTA

# ── Стандартные AOSP приложения (без Google замен) ───────────────────────────
PRODUCT_PACKAGES += \
    Contacts \
    Calendar \
    DeskClock \
    DocumentsUI \
    Gallery2 \
    Messaging \
    MusicFX \
    Nfc \
    StorageManager

# ── Оверлеи ──────────────────────────────────────────────────────────────────
PRODUCT_PACKAGES += \
    RiverGodFrameworksOverlay \
    RiverGodSettingsOverlay \
    RiverGodSystemUIOverlay

PRODUCT_ENFORCE_RRO_TARGETS := *

# ── Приватность ───────────────────────────────────────────────────────────────
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.privacy_guard_default=1 \
    ro.rivergod.privacy=1 \
    ro.error.receiver.default=rivergod \
    persist.sys.usb.config=none \
    debug.atrace.tags.enableflags=0

# ── Производительность ────────────────────────────────────────────────────────
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.vendor.qti.sys.fw.bservice_enable=true \
    ro.vendor.qti.sys.fw.bservice_limit=5 \
    ro.vendor.qti.sys.fw.bservice_age=5000 \
    ro.vendor.qti.sys.fw.use_trim_settings=true \
    dalvik.vm.dex2oat-filter=speed \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.image-dex2oat-filter=speed \
    pm.dexopt.first-boot=verify \
    pm.dexopt.boot-after-ota=verify \
    pm.dexopt.install=speed-profile \
    pm.dexopt.bg-dexopt=speed-profile \
    net.tcp.default_init_rwnd=60

# ── Клавиатура и браузер по умолчанию ────────────────────────────────────────
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.default_ime=com.rivergod.keyboard/.RiverGodKeyboard \
    ro.url.browser=com.rivergod.browser

# ── OTA ──────────────────────────────────────────────────────────────────────
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    ro.rivergod.ota.server=https://ota.rivergod.os \
    ro.rivergod.ota.device=raphael

# ── Локали ───────────────────────────────────────────────────────────────────
PRODUCT_LOCALES := ru_RU en_US
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += ro.product.locale=ru-RU

# ── UI ───────────────────────────────────────────────────────────────────────
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    persist.sys.ui.hw=1 \
    persist.sys.scrollingcache=2 \
    ro.sf.lcd_density=440

# ── Boot animation + init скрипты ────────────────────────────────────────────
PRODUCT_COPY_FILES += \
    vendor/rivergod/media/bootanimation.zip:$(TARGET_COPY_OUT_PRODUCT)/media/bootanimation.zip \
    vendor/rivergod/config/init.rivergod.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.rivergod.rc \
    vendor/rivergod/config/init.rivergod.godmode.sh:$(TARGET_COPY_OUT_VENDOR)/etc/rivergod/init.rivergod.godmode.sh

# ── Базовые AOSP ─────────────────────────────────────────────────────────────
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
