#include "prc_inc_racial"	

int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_HALFELF)
        return FALSE;
    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_ELF)
        return FALSE;

    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFELF)
        return TRUE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_ELF)
        return TRUE;

 return FALSE;
}
