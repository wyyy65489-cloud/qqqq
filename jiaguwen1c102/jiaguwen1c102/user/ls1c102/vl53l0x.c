#include "iic.h"
#include "ls1x_latimer.h"

#define VL53L0X_ADDR 0x52

void VL53L0X_WriteByte(uint8_t reg, uint8_t data) {
    Sensor_IIC_Start();
    Sensor_IIC_Send_Byte(VL53L0X_ADDR);
    Sensor_IIC_Wait_Ack();
    Sensor_IIC_Send_Byte(reg);
    Sensor_IIC_Wait_Ack();
    Sensor_IIC_Send_Byte(data);
    Sensor_IIC_Wait_Ack();
    Sensor_IIC_Stop();
}

uint16_t VL53L0X_GetDistance(void) {
    uint8_t data[12];
    VL53L0X_WriteByte(0x00, 0x01); // 启动测量
    delay_ms(50);
    
    Sensor_IIC_Start();
    Sensor_IIC_Send_Byte(VL53L0X_ADDR);
    Sensor_IIC_Wait_Ack();
    Sensor_IIC_Send_Byte(0x14); 
    Sensor_IIC_Wait_Ack();
    
    Sensor_IIC_Start();
    Sensor_IIC_Send_Byte(VL53L0X_ADDR | 0x01);
    Sensor_IIC_Wait_Ack();
    for(int i=0; i<11; i++) data[i] = Sensor_IIC_Read_Byte(1);
    data[11] = Sensor_IIC_Read_Byte(0);
    Sensor_IIC_Stop();

    return ((uint16_t)data[10] << 8) | data[11];
}