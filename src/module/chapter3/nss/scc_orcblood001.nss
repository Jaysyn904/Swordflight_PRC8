//Check if PC is a half-orc

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_HALFORC)
  return TRUE;

 return FALSE;
}
