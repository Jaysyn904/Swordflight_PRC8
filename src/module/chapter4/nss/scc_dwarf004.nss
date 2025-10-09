//Check if PC is a dwarf. Does NOT exclude shifted, polymorphed, etc.

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_DWARF)
  return TRUE;

 return FALSE;
}
