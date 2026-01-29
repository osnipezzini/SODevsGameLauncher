pub struct NativeGpioSettings {
    pub pin_mode: Vec<i32>,
    pub button_mode: Vec<i32>,
    pub extension_mode: i32,
    pub spi_mode: i32,
    pub spi_latch_mode: i32,
    pub spi_latch_delay: i32,
    pub spi_clk_pulse_length: i32,
}
