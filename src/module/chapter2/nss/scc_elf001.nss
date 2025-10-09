//Check if PC is an elf.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_ELF)
  return TRUE;

 return FALSE;
}
