#include "prc_inc_racial"	

int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_HALFORC)
        return FALSE;

    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFORC)
        return TRUE;

 return FALSE;
}
