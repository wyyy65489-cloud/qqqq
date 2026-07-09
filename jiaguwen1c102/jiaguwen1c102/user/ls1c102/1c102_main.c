
#include "ls1x.h"
#include "Config.h"
#include "ls1x_gpio.h"
#include "UserGpio.h"
#include "ls1x_latimer.h"
#include "ls1c102_ptimer.h"
#include "ls1x_common.h"
#include "ls1x_gpio.h"
#include "ls1x_exti.h"
#include "ls1x_latimer.h"
#include "ls1x_rtc.h"
#include "ls1c102_touch.h"
#include "ls1x_string.h"
#include "ls1x_wdg.h"
#include "ls1x_uart.h"
#include "ls1x_spi.h"
#include "ls1c102_i2c.h"
#include "ls1x_uart.h"
#include "ls1x_clock.h"
#include "UserGpio.h"
#include "oled.h"
#include "queue.h"
#include "LED.h"
#include "KEY.h"
#include "BEEP.h"
#include "oledpic.h"
#include "hong.h"
#include "UserGpio.h"
#include "Config.h"
#include "dht11.h"
#include "iic.h"
#include "queue.h"
#include "fumes.h"
#include "ftrans.h"
#include "hongwai.h"
#include "adc.h"
#include "yuyin.h"
#include "keyjia.h"
#include "sim900.h"


#define LED 20

extern uint16_t VL53L0X_GetDistance(void);

int Sec=0,Hour=17,Min=50;
uint8_t received_data = 0;
#define KEY1_PIN    GPIO_PIN_22
uint8_t Read_length;
uint8_t Read_length2;
uint16_t i=0,j=0;
char dispbuf[50];
char English_message[]={"warning!!!"};                             //英文短信内容
char phonenumber[]={"18661820626"}; 
char str[30];
uint8_t key_value = 0;
uint8_t License_Plate[12];
char arr[30];
int smoke_temp;
int buffer[4];
uint16_t hum1;
uint16_t tem1;
int sunshine_temp=0;
int flag_yuyin=0;
int flag_camera=0;
int flag_fire=0;
int flag_infrared=0;
int flag_redled=0;
int flag_yellowled=1;
int keynum=0;
int flag_sim=0;
int flag_door=0;
int flag_jingbao=0;
int sec1;

int main(int arg, char *args[])
{
   
    SystemClockInit(); // 时钟等系统配置
    GPIOInit();        // io配置
    IIC_Init();
    Sensor_IIC_Init();  // 传感器路
    
    OLED_Init();
    OLED_Clear();
    EnableInt(); // 开总中断
    gpio_set_direction(KEY1, GPIO_Mode_In);
    Uart1_init(9600);
    Uart0_init(115200);
    BEEP_Init(); 
    LED_Init();
    KEY_Init();
    HONG_Init();
    Smoke_Init();
    EnableInt(); 
    FLAME_Init();
    Queue_Init(&Circular_queue);	
    timer_init(6);
	OLED_Show_Str(0,6,"Clock",16);
    OLED_Show_Str(64,6,":",16);
    OLED_Show_Str(89,6,":",16);
    Sunshine_Init();
    gpio_write_pin(GPIO_PIN_18, 0);
    gpio_set_direction(GPIO_PIN_18,GPIO_Mode_In);
    UART_SendString(UART1,"AT\r\n");
    delay_ms(1000);

    UART_SendString(UART1,"AT+CSQ\r\n");
    delay_ms(1000);
   //gpio_write_pin(GPIO_PIN_37,0);
    while (1)
    {    
        flag_camera=gpio_get_pin(GPIO_PIN_18);
        OLED_ShowInt32Num(48,6,Hour,2,16);
        OLED_ShowInt32Num(72,6,Min,2,16);
        OLED_ShowInt32Num(96,6,Sec,2,16);
        //OLED_ShowInt32Num(80,0,flag_yuyin,2,16);
        keynum=KEY_Check();
        tiaojie(keynum);
        DHT11_Test();
        sunshine_temp=Sunshine_Test();//光照检测
        Smoke_Read_Data(&smoke_temp);//烟雾浓度检测
        flag_fire=FLAME_Test();//火焰检测
       
        flag_infrared=infrared(Hour);//红外检测，传入的参数是时间
       //温湿度检测
       if(tem1 >=20 && tem1 <=32 
        && hum1 >=40 && hum1 <=80 
        )
    {
        OLED_Show_Str(64,4,"good",16);
    }
    else
    {
        OLED_Show_Str(64,4,"bad env",16);
        BEEP_ON;
        delay_ms(500);
        BEEP_OFF;
        delay_ms(500);
    
    }
         uint16_t dist = VL53L0X_GetDistance();
        char buf[20];
        
        sprintf(buf, "Dist: %4d mm", dist);
        OLED_Show_Str(0, 0, buf, 16);
        
        printf("Dist: %d mm\n", dist);
        
        
           hum1=hum();
           tem1=tem();
        
          buffer[0]=tem1;
          buffer[1]=hum1;
          buffer[2]=smoke_temp;
          buffer[3]=0;      
          OLED_ShowInt32Num(0,4,buffer[2],3,16);
          
          UART_SendData(UART0,'#');
          for(int i=0;i<=3;i++)
         {
              send(buffer[i]);
         }
          UART_SendData(UART0,'$');

          flag_yuyin=10;
    }
    return 0;
}

