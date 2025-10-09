#include "prc_inc_racial"	

//Check if PC is not a halfling
int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFLING)
     return FALSE;

 return TRUE;
}
