#include "prc_inc_racial"	

int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_DWARF)
        return FALSE;
    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_GNOME)
        return FALSE;
    if(MyPRCGetRacialType(OBJECT_SELF)== RACIAL_TYPE_HALFLING)
        return FALSE;

    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_DWARF)
        return TRUE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_GNOME)
        return TRUE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFLING)
        return TRUE;

 return FALSE;
}
