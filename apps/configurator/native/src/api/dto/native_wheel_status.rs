use crate::api::dto::native_firmware_version::NativeFirmwareVersion;

pub struct NativeWheelStatus {
    pub position: i32,
    pub torque: i32,
    pub buttons: i32,
    pub adc: Vec<i32>,
    pub is_connected: bool,
    pub firmware: NativeFirmwareVersion,
    pub is_registered: bool,
    pub device_id: Option<Vec<u32>>,
    pub serial_key: Option<Vec<u32>>,
}
