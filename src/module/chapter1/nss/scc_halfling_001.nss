#include "prc_inc_racial"	

//Check if PC is a halfling
int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFLING)
     return TRUE;

 return FALSE;
}
