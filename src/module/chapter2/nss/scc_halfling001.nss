//Check if PC is a halfling.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_HALFLING)
  return TRUE;

 return FALSE;
}
