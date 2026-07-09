#include "keyjia.h"


extern int Min,Hour,flag_yuyin;
void tiaojie(int keynum)
{
    if(keynum==1)
    {
        Min++;
        if(Min>59)
        {
            Hour++;
            Min=0;
            if(Hour>23)
            {
                Hour=0;
            }
        }
    }
    if(keynum==2)
    {
        Hour++;
        if(Hour>23)
        {
            Hour=0;
        }
    }
    if(keynum==3)

    {
        flag_yuyin=4;
    }
}