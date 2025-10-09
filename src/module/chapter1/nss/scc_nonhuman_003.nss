#include "prc_inc_racial"	

int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HUMAN)
  return FALSE;

 if(MyPRCGetRacialType(GetPCSpeaker()) == MyPRCGetRacialType(OBJECT_SELF))
  return FALSE;

 return TRUE;
}
