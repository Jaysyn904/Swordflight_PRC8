#include "prc_inc_racial"	

int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_ELF)
     return TRUE;

 return FALSE;
}
