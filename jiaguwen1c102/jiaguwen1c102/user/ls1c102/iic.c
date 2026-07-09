#include "iic.h"

// 修复：增加足够的延时，确保 I2C 通讯稳定
void IIC_Delay(void) {
    volatile int i = 50; // 增加循环次数
    while (i--) { __asm__("nop"); }
}

// ================= OLED 路驱动 (GPIO1/57) =================
void IIC_Init(void) {
    gpio_pin_remap(OLED_SCL, GPIO_FUNC_GPIO);
    gpio_pin_remap(OLED_SDA, GPIO_FUNC_GPIO);
    gpio_set_direction(OLED_SCL, GPIO_Mode_Out);
    gpio_set_direction(OLED_SDA, GPIO_Mode_Out);
    gpio_write_pin(OLED_SCL, 1);
    gpio_write_pin(OLED_SDA, 1);
}

void IIC_Start(void) {
    gpio_set_direction(OLED_SDA, GPIO_Mode_Out);
    gpio_write_pin(OLED_SDA, 1);
    gpio_write_pin(OLED_SCL, 1);
    IIC_Delay();
    gpio_write_pin(OLED_SDA, 0);
    IIC_Delay();
    gpio_write_pin(OLED_SCL, 0);
}

void IIC_Stop(void) {
    gpio_set_direction(OLED_SDA, GPIO_Mode_Out);
    gpio_write_pin(OLED_SCL, 0);
    gpio_write_pin(OLED_SDA, 0);
    IIC_Delay();
    gpio_write_pin(OLED_SCL, 1);
    gpio_write_pin(OLED_SDA, 1);
    IIC_Delay();
}

uint8_t IIC_Wait_Ack(void) {
    uint8_t time = 0;
    gpio_set_direction(OLED_SDA, GPIO_Mode_In);
    gpio_write_pin(OLED_SCL, 1);
    IIC_Delay();
    while (gpio_get_pin(OLED_SDA)) {
        time++;
        if (time > 250) { IIC_Stop(); return 1; }
    }
    gpio_write_pin(OLED_SCL, 0);
    return 0;
}

void IIC_Send_Byte(uint8_t txd) {
    gpio_set_direction(OLED_SDA, GPIO_Mode_Out);
    for (int t = 0; t < 8; t++) {
        gpio_write_pin(OLED_SDA, (txd & 0x80) >> 7);
        txd <<= 1;
        IIC_Delay();
        gpio_write_pin(OLED_SCL, 1);
        IIC_Delay();
        gpio_write_pin(OLED_SCL, 0);
        IIC_Delay();
    }
}

// ================= 传感器路驱动 (GPIO4/5) =================
void Sensor_IIC_Init(void) {
    gpio_pin_remap(SENSOR_SCL, GPIO_FUNC_GPIO);
    gpio_pin_remap(SENSOR_SDA, GPIO_FUNC_GPIO);
    gpio_set_direction(SENSOR_SCL, GPIO_Mode_Out);
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_Out);
    gpio_write_pin(SENSOR_SCL, 1);
    gpio_write_pin(SENSOR_SDA, 1);
}

void Sensor_IIC_Start(void) {
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_Out);
    gpio_write_pin(SENSOR_SDA, 1); gpio_write_pin(SENSOR_SCL, 1);
    IIC_Delay(); gpio_write_pin(SENSOR_SDA, 0);
    IIC_Delay(); gpio_write_pin(SENSOR_SCL, 0);
}

void Sensor_IIC_Stop(void) {
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_Out);
    gpio_write_pin(SENSOR_SCL, 0); gpio_write_pin(SENSOR_SDA, 0);
    IIC_Delay(); gpio_write_pin(SENSOR_SCL, 1);
    IIC_Delay(); gpio_write_pin(SENSOR_SDA, 1);
}

uint8_t Sensor_IIC_Wait_Ack(void) {
    uint8_t time = 0;
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_In);
    gpio_write_pin(SENSOR_SCL, 1); IIC_Delay();
    while (gpio_get_pin(SENSOR_SDA)) {
        time++; if (time > 200) { Sensor_IIC_Stop(); return 1; }
    }
    gpio_write_pin(SENSOR_SCL, 0); return 0;
}

void Sensor_IIC_Send_Byte(uint8_t txd) {
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_Out);
    for (int t = 0; t < 8; t++) {
        gpio_write_pin(SENSOR_SDA, (txd & 0x80) >> 7);
        txd <<= 1; IIC_Delay();
        gpio_write_pin(SENSOR_SCL, 1); IIC_Delay();
        gpio_write_pin(SENSOR_SCL, 0); IIC_Delay();
    }
}

uint8_t Sensor_IIC_Read_Byte(unsigned char ack) {
    unsigned char i, receive = 0;
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_In);
    for (i = 0; i < 8; i++) {
        gpio_write_pin(SENSOR_SCL, 0); IIC_Delay();
        gpio_write_pin(SENSOR_SCL, 1); receive <<= 1;
        if (gpio_get_pin(SENSOR_SDA)) receive++;
        IIC_Delay();
    }
    gpio_write_pin(SENSOR_SCL, 0);
    gpio_set_direction(SENSOR_SDA, GPIO_Mode_Out);
    gpio_write_pin(SENSOR_SDA, !ack); IIC_Delay();
    gpio_write_pin(SENSOR_SCL, 1); IIC_Delay();
    gpio_write_pin(SENSOR_SCL, 0);
    return receive;
}