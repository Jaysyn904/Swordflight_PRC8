#include "prc_inc_racial"	

int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_DWARF)
     return TRUE;

 return FALSE;
}
