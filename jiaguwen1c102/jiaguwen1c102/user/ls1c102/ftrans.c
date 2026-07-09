
#include "ftrans.h"

uint32_t Serial_Pow(uint32_t X,uint32_t Y)
{
uint32_t Result =1;
    while(Y--)
    {
         Result *=X;
    }
return Result;

}

void ftrans(int x)
{
    Uart0_init(115200);
    int i=0,m=0;
    for(i=x;i>0;m++)
    {
        i=i/10;
    }
    for(i=0;i<m;i++)
    {
        UART_SendData(UART0,x/Serial_Pow(10,m-i-1)%10+'0');
    }
}
void send(int number)
{
    //UART_SendData(UART0,'#');
              ftrans(number);
              UART_SendData(UART0,' ');
          
          //UART_SendData(UART0,'$');

}
         