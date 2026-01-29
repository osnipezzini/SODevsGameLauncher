use crate::api::dto::native_wheel_status::NativeWheelStatus;
use crate::api::dto::native_hardware_settings::NativeHardwareSettings;
use crate::api::dto::native_effect_settings::NativeEffectSettings;
use crate::api::dto::native_gpio_settings::NativeGpioSettings;
use crate::api::dto::native_adc_settings::NativeAdcSettings;

pub struct NativeHandshake {
    pub status: NativeWheelStatus,
    pub hw: NativeHardwareSettings,
    pub fx: NativeEffectSettings,
    pub gpio: NativeGpioSettings,
    pub adc: NativeAdcSettings,
}
