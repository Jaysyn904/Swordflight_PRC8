//Check if a PC (presumably a Shifter) is currently an Undead.

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRace=MyPRCGetRacialType(oPC);

 if (nRace==RACIAL_TYPE_UNDEAD)
  return TRUE;

 return FALSE;
}
