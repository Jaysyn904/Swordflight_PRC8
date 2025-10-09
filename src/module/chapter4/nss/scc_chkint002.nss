//Medium Intelligence Check
//Returns true automatically if attribute is high enough (15+).
//Medium-range attribute has a random chance of success:
//14: 75% chance of success.
//12-13: 50% chance of success.
//11: 25% chance of success.
//No chance of success if attribue is not above average (i.e. > 10)

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nInt=GetAbilityScore(oPC,ABILITY_INTELLIGENCE);
 int nMod=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nRnd=d4()+nMod;

 if (nInt >= 15)
  return TRUE;

 else if (nInt >= 11 && nRnd >= 4)
  return TRUE;


 return FALSE;
}
