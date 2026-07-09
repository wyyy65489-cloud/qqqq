#include "yuyin.h"

extern int flag_yellowled;
extern flag_door;
int yellowled=1;

void yuyin_cam(int flag_yuyin)
{
 if(flag_yuyin==1)
 {
    gpio_write_pin(GPIO_PIN_15,1);//打开黄灯
    yellowled=1;
    flag_yellowled=0;
 }
 else if(flag_yuyin==0 && yellowled==1)
 {
    gpio_write_pin(GPIO_PIN_15,0);//关闭黄灯
    yellowled=0;
    flag_yellowled=1;
 }
 else if(flag_yuyin==2)
 {
    gpio_write_pin(GPIO_PIN_14,1);//打开警笛
    gpio_write_pin(GPIO_PIN_19,1);//打开红灯
   // sim900a_send_English_message(English_message,phonenumber);
 }
 else if(flag_yuyin==3) 
 {
    gpio_write_pin(GPIO_PIN_14,0);//关闭警笛
    gpio_write_pin(GPIO_PIN_19,0);//关闭红灯
    //flag_door=0;
 }
 else if(flag_yuyin==4)
 {
   flag_door=1;
   //gpio_write_pin(GPIO_PIN_18, 0);

 }
 else if(flag_yuyin==5)
 {
   flag_door=1;
   //gpio_write_pin(GPIO_PIN_18, 0);
 }
}