#ifndef __HONG_H
#define __HONG_H

#include "ls1x.h"
#include "ls1x_gpio.h"   
#include "ls1x_latimer.h"



#define HONG_Pin 			GPIO_PIN_37

#define	HONG	gpio_get_pin(HONG_Pin)

void HONG_Init(void);


#endif 