//Check if PC is elf or half-elf. This one checks current, not base race

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_ELF || MyPRCGetRacialType(oPC)==RACIAL_TYPE_HALFELF)
  return TRUE;

 /*if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return TRUE;*/

 return FALSE;
}
