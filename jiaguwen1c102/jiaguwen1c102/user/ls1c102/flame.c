#include "flame.h"
#include "ls1x_exti.h"
uint8_t display[20];

void FLAME_Init(void)
{
	gpio_set_direction(FLAME_Pin, GPIO_Mode_In);
}

int FLAME_Test(void)
{
	//OLED_Show_Str(50,4,"状态：",16);
	if(FLAME){
		//OLED_Show_Str(90,4,"无火",16);
        return 0;
	}else{
		//OLED_Show_Str(90,4,"有火",16);
        return 1;
	}
	
}
