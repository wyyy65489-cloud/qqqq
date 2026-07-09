#ifndef __FLAME_H
#define __FLAME_H


#include "ls1x.h"
#include "ls1x_gpio.h"   
#include "ls1x_latimer.h"

#define FLAME_Pin 			GPIO_PIN_40

#define	FLAME	gpio_get_pin(FLAME_Pin)

void FLAME_Init(void);
int FLAME_Test(void);

#endif 

