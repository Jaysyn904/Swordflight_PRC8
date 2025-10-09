//Check if PC is a halfling.
//Only returns if PC is speaking to someone of a different race.
//Also includes random factor.

#include "prc_inc_racial"

int StartingConditional()
{
 int nDr=d6();
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nDr > 1)
  return FALSE;

 if (nRace==MyPRCGetRacialType(OBJECT_SELF))
  return FALSE;

 if (nRace==RACIAL_TYPE_HALFLING)
  return TRUE;

 return FALSE;
}
