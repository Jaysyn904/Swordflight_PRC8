//Check if PC is NOT an elf or half-elf
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return FALSE;

 return TRUE;
}
