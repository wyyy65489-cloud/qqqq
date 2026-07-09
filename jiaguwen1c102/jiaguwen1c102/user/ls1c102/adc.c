#include "adc.h"

#define R0 		24329	
//int cvalue = 0;

__IO uint16_t adc_value[4];



void adc_config(void)
{
    AFIO_RemapConfig(AFIOC, ADC_GPIO_Pin, 0);      
    Adc_powerOn();                                 
    //                    
}



void Sunshine_Init(void)
{
	adc_config();
}

char print_buf[20]={0};
int Sunshine_Test(void) 
{
    Adc_open(ADC_CHANNEL);    
    Adc_close(ADC_CHANNEL_I6); 
	// float adcx_temp,vol,Rs,temp;
    uint32_t adcx_temp=0;
	adcx_temp = Adc_Measure(ADC_CHANNEL);        
	OLED_ShowInt32Num(80,2,(uint32_t)adcx_temp,4,16);
	return adcx_temp;
}
