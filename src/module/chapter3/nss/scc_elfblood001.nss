//Check if PC is elf or half-elf
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return TRUE;

 return FALSE;
}
