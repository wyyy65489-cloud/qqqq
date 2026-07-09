#include "hong.h"

uint8_t display[20];

void HONG_Init(void)
{
	gpio_set_direction(HONG_Pin, GPIO_Mode_In);
}