#ifndef __IIC_H
#define __IIC_H

#include "ls1x_gpio.h"
#include "ls1x_latimer.h"

// --- OLED 专用引脚 (板载固定) ---
#define OLED_SCL GPIO_PIN_57
#define OLED_SDA GPIO_PIN_1

// --- 传感器专用引脚 (请连接到排针上的 GPIO4 和 GPIO5) ---
#define SENSOR_SCL GPIO_PIN_4
#define SENSOR_SDA GPIO_PIN_5

// 通用延时
void IIC_Delay(void);

// OLED I2C 函数 (供 oled.c 调用)
void IIC_Init(void);
void IIC_Start(void);
void IIC_Stop(void);
void IIC_Send_Byte(uint8_t txd);
uint8_t IIC_Wait_Ack(void);

// 传感器 I2C 函数 (供 vl53l0x.c 调用)
void Sensor_IIC_Init(void);
void Sensor_IIC_Start(void);
void Sensor_IIC_Stop(void);
void Sensor_IIC_Send_Byte(uint8_t txd);
uint8_t Sensor_IIC_Read_Byte(unsigned char ack);
uint8_t Sensor_IIC_Wait_Ack(void);

#endif