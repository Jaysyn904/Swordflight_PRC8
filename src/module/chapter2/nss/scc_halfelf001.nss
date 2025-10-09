//Check if PC is a half-elf

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_HALFELF)
  return TRUE;

 return FALSE;
}
