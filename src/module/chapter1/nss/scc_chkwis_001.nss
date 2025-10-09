//Wisdom Check, easy
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBonus=GetAbilityModifier(ABILITY_WISDOM,oPC);

 if ((d6()+nBonus) >= 3)
  return TRUE;

 return FALSE;
}
