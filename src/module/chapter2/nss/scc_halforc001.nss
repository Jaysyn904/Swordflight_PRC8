//Check if PC is a half-orc.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_HALFORC)
  return TRUE;

 return FALSE;
}
