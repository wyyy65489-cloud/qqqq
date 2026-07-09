#ifndef __adc_H
#define __adc_H

#include <Config.h>
#include "ls1x.h"
#include "ls1x_gpio.h"   
#include "ls1x_latimer.h"
#include "ls1c102_adc.h"
#include "../user/ls1c102/oled.h"


#define ADC_GPIO_Pin 		GPIO_PIN_17
#define	ADC_CHANNEL         ADC_CHANNEL_I7


void adc_config(void);
uint16_t adc_channel_sample(uint8_t channel);
int Sunshine_Test(void);
void Sunshine_Init(void);

#endif 
