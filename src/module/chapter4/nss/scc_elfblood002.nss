//Check if PC is elf or half-elf, plus random factor

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRnd=d4();

 if (nRnd > 1)
  return FALSE;

 /*if (MyPRCGetRacialType(OBJECT_SELF)==RACIAL_TYPE_ELF || MyPRCGetRacialType(OBJECT_SELF)==RACIAL_TYPE_HALFELF)
  return FALSE;*/

 if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return TRUE;

 return FALSE;
}
