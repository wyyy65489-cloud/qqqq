#ifndef __VL53L0X_LS1C_H
#define __VL53L0X_LS1C_H

#include "ls1x.h"
#include "iic.h"

#define VL53L0X_Addr 0x52  // 默认I2C地址

// 寄存器地址定义
#define REG_IDENT_MODEL_ID         0xc0
#define REG_SYSRANGE_START         0x00
#define REG_RESULT_RANGE_STATUS    0x14

void VL53L0X_WriteByte(uint8_t reg, uint8_t data);
uint8_t VL53L0X_ReadByte(uint8_t reg);
uint16_t VL53L0X_ReadDistance(void);

#endif