//Check if PC is human.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_HUMAN)
  return TRUE;

 return FALSE;
}
