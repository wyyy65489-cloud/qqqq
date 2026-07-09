#include "hongwai.h"

//extern Hour;
int infrared(int Hour)
{
    if(HONG)//读取红外热释电传感器信息
        {        
 		    //OLED_Show_Str(0,0,"状态: 有人",16);
            if(Hour >= 23 || Hour<=6)
            {
            
           // gpio_write_pin(GPIO_PIN_63, 1); 
            //LED_On(LED1);       //点亮LED1
            //LED_On(LED2);
            //LED_On(LED3);
            //LED_On(LED4);
            //delay_ms(1000);          //延时500ms 
            //LED_Off(LED1);      //熄灭LED1
            //LED_Off(LED2); 
            //LED_Off(LED3); 
            //LED_Off(LED4); 
            return 1;
            }
            
        }
        else
        {
            //OLED_Show_Str(0,0,"状态: 无人  ",16);
            gpio_write_pin(GPIO_PIN_63, 0);  
            return 0;
        }
}
