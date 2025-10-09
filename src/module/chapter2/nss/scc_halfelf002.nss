//Check if PC is a half-elf.
//Only returns if PC is speaking to a human.
//Also includes random factor.

#include "prc_inc_racial"

int StartingConditional()
{
 int nDr=d6();
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nDr > 1)
  return FALSE;

 if (MyPRCGetRacialType(OBJECT_SELF) != RACIAL_TYPE_HUMAN)
  return FALSE;

 if (nRace==RACIAL_TYPE_HALFELF)
  return TRUE;

 return FALSE;
}
