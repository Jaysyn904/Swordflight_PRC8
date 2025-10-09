//Easy wisdom check
//12+: success certain.
//10-11: 2/3 chance of success.
//8-9: 1/3 chance of success.

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nRnd=d3()+nMod;

 if (nRnd >= 2)
  return TRUE;

 return FALSE;
}
