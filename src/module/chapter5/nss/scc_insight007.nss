int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nInt=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nScore=nWis+nInt;

 if (nScore > 3)
  return TRUE;

 return FALSE;
}
