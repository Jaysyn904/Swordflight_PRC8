//Check if PC is an elf or half-elf

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_ELF || nRace==RACIAL_TYPE_HALFELF)
  return TRUE;

 return FALSE;
}
