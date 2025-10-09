#include "prc_inc_racial"	

int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HUMAN)
        return FALSE;

    if(MyPRCGetRacialType(GetPCSpeaker()) == MyPRCGetRacialType(OBJECT_SELF))
        return TRUE;

   return FALSE;
}
