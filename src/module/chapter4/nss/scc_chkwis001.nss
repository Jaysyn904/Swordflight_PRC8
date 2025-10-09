//Easy wisdom check
//14+: success certain.
//12: 2/3 chance of success.
//10-11: 1/3 chance of success.
//9-: no chance of success.

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nRnd=d3()+nMod;

 if (nRnd > 2)
  return TRUE;

 return FALSE;
}
