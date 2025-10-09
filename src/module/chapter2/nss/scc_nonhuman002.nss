//See if PC is non-human
//and is speaking to a human.
//Also check for random factor.

#include "prc_inc_racial"

int StartingConditional()
{
 int nDr=d6();

 if (nDr > 1)
  return FALSE;

 if (MyPRCGetRacialType(OBJECT_SELF) != RACIAL_TYPE_HUMAN)
  return FALSE;

 if (MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HUMAN)
  return FALSE;

 return TRUE;
}
