//Check if PC is a dwarf.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_DWARF)
  return TRUE;

 return FALSE;
}
