use ffbeast_controller::{HardwareService, WheelInterface};
use anyhow::Result;
use flutter_rust_bridge::frb;
use std::sync::{Arc, Mutex};
use once_cell::sync::OnceCell;
use crate::api::dto::native_wheel_status::NativeWheelStatus;
use crate::api::dto::native_firmware_version::NativeFirmwareVersion;
use crate::api::dto::native_effect_settings::NativeEffectSettings;
use crate::api::dto::native_hardware_settings::NativeHardwareSettings;
use crate::api::dto::native_gpio_settings::NativeGpioSettings;
use crate::api::dto::native_adc_settings::NativeAdcSettings;
use crate::api::dto::native_handshake::NativeHandshake;

static GLOBAL_HARDWARE_SERVICE: OnceCell<Arc<Mutex<HardwareService>>> = OnceCell::new();

#[frb(opaque)]
pub struct NativeHardwareService {
    inner: Arc<Mutex<HardwareService>>,
}

impl NativeHardwareService {
    #[frb(sync)]
    pub fn new() -> NativeHardwareService {
        let inner = GLOBAL_HARDWARE_SERVICE.get_or_init(|| {
            Arc::new(Mutex::new(HardwareService::new()))
        }).clone();
        
        NativeHardwareService { inner }
    }

    pub fn connect(&self) -> Result<()> {
        let service = self.inner.lock().unwrap();
        service.connect()
    }

    pub fn is_connected(&self) -> bool {
        let service = self.inner.lock().unwrap();
        service.is_connected()
    }
    
    pub fn poll_status(&self) -> Result<NativeWheelStatus> {
        let service = self.inner.lock().unwrap();
        let status = service.read_status()?;
        
        Ok(NativeWheelStatus {
            position: status.position as i32,
            torque: status.torque as i32,
            buttons: status.buttons as i32,
            adc: status.adc.map(|x| x as i32).to_vec(),
            is_connected: status.is_connected,
            firmware: NativeFirmwareVersion {
                release_type: status.firmware.release_type as i32,
                major: status.firmware.major as i32,
                minor: status.firmware.minor as i32,
                patch: status.firmware.patch as i32,
            },
            is_registered: status.is_registered,
            device_id: status.device_id.map(|id| id.to_vec()),
            serial_key: status.serial_key.map(|k| k.to_vec()),
        })
    }

    pub fn get_handshake(&self) -> Result<NativeHandshake> {
        let service = self.inner.lock().unwrap();
        
        // Initial status
        let status = service.read_status()?;
        let fx = service.read_effect_settings()?;
        let hw = service.read_hardware_settings()?;
        let gpio = service.read_gpio_settings()?;
        let adc = service.read_adc_settings()?;

        Ok(NativeHandshake {
            status: NativeWheelStatus {
                position: status.position as i32,
                torque: status.torque as i32,
                buttons: status.buttons as i32,
                adc: status.adc.map(|x| x as i32).to_vec(),
                is_connected: status.is_connected,
                firmware: NativeFirmwareVersion {
                    release_type: status.firmware.release_type as i32,
                    major: status.firmware.major as i32,
                    minor: status.firmware.minor as i32,
                    patch: status.firmware.patch as i32,
                },
                is_registered: status.is_registered,
                device_id: status.device_id.map(|id| id.to_vec()),
                serial_key: status.serial_key.map(|k| k.to_vec()),
            },
            fx: NativeEffectSettings {
                motion_range: fx.motion_range as i32,
                total_effect_strength: fx.total_effect_strength as i32,
                integrated_spring_strength: fx.integrated_spring_strength as i32,
                static_dampening_strength: fx.static_dampening_strength as i32,
                dynamic_dampening_strength: fx.dynamic_dampening_strength as i32,
                soft_stop_strength: fx.soft_stop_strength as i32,
                soft_stop_range: fx.soft_stop_range as i32,
                soft_stop_dampening_strength: fx.soft_stop_dampening_strength as i32,
                direct_x_constant_strength: fx.direct_x_constant_strength as i32,
                direct_x_periodic_strength: fx.direct_x_periodic_strength as i32,
                direct_x_spring_strength: fx.direct_x_spring_strength as i32,
                direct_x_constant_direction: fx.direct_x_constant_direction as i32,
            },
            hw: NativeHardwareSettings {
                encoder_cpr: hw.encoder_cpr as i32,
                power_limit: hw.power_limit as i32,
                braking_limit: hw.braking_limit as i32,
                amplifier_gain: hw.amplifier_gain as i32,
                pole_pairs: hw.pole_pairs as i32,
                calibration_speed: hw.calibration_speed as i32,
                calibration_magnitude: hw.calibration_magnitude as i32,
                force_enabled: hw.force_enabled != 0,
                encoder_direction: hw.encoder_direction as i32,
                force_direction: hw.force_direction as i32,
                debug_torque: hw.debug_torque as i32,
                proportional_gain: hw.proportional_gain as i32,
                integral_gain: hw.integral_gain as i32,
                position_smoothing: hw.position_smoothing as i32,
                speed_buffer_size: hw.speed_buffer_size as i32,
            },
            gpio: NativeGpioSettings {
                pin_mode: hw_array_to_vec(&gpio.pin_mode),
                button_mode: hw_array_to_vec(&gpio.button_mode),
                extension_mode: gpio.extension_mode as i32,
                spi_mode: gpio.spi_mode as i32,
                spi_latch_mode: gpio.spi_latch_mode as i32,
                spi_latch_delay: gpio.spi_latch_delay as i32,
                spi_clk_pulse_length: gpio.spi_clk_pulse_length as i32,
            },
            adc: {
                let raxis_min = adc.raxis_min;
                let raxis_max = adc.raxis_max;
                let raxis_smoothing = adc.raxis_smoothing;
                let raxis_to_button_low = adc.raxis_to_button_low;
                let raxis_to_button_high = adc.raxis_to_button_high;
                
                NativeAdcSettings {
                    raxis_min: hw_array_to_vec_u16(&raxis_min),
                    raxis_max: hw_array_to_vec_u16(&raxis_max),
                    raxis_smoothing: hw_array_to_vec(&raxis_smoothing),
                    raxis_to_button_low: hw_array_to_vec(&raxis_to_button_low),
                    raxis_to_button_high: hw_array_to_vec(&raxis_to_button_high),
                    raxis_invert: adc.raxis_invert.iter().map(|&x| x != 0).collect(),
                }
            }
        })
    }

    pub fn update_hardware_setting(&self, id: i32, index: i32, data: Vec<u8>) -> Result<()> {
        let service = self.inner.lock().unwrap();
        // Convert i32 to u8 then to HardwareSettingId
        let field_id: ffbeast_controller::models::HardwareSettingId = (id as u8).into();
        service.update_hardware_setting(field_id, index as u8, data)
    }

    pub fn save_settings(&self) -> Result<()> {
        let service = self.inner.lock().unwrap();
        service.save_settings()
    }
    
    pub fn reboot_device(&self) -> Result<()> {
        let service = self.inner.lock().unwrap();
        service.reboot_device()
    }
    
    pub fn enter_dfu(&self) -> Result<()> {
        let service = self.inner.lock().unwrap();
        service.switch_to_dfu()
    }

    pub fn reset_center(&self) -> Result<()> {
         let service = self.inner.lock().unwrap();
         service.send_reset_center()
    }

    pub fn activate_license(&self, key: Vec<u32>) -> Result<()> {
        let service = self.inner.lock().unwrap();
        if key.len() != 3 {
             return Err(anyhow::anyhow!("Invalid key length"));
        }
        let key_arr = [key[0], key[1], key[2]];
        service.activate_license(key_arr)
    }
}

fn hw_array_to_vec(arr: &[u8]) -> Vec<i32> {
    arr.iter().map(|&x| x as i32).collect()
}

fn hw_array_to_vec_u16(arr: &[u16]) -> Vec<i32> {
    arr.iter().map(|&x| x as i32).collect()
}

pub fn create_log_stream(sink: crate::frb_generated::StreamSink<String>) -> Result<()> {
    crate::api::logging::create_log_stream(sink)
}
