/*Difficult Strength Check
Returns true automatically if attribute is high enough (23+).
Medium-range attribute has a random chance of success:
22: 90% chance of success
20-21: 70% chance of success.
18-19: 50% chance of success.
16-17: 30% chance of success.
15: 10% chance of success.
No chance of success if attribute is not well above average (i.e. > 14)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nStr=GetAbilityScore(oPC,ABILITY_STRENGTH);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC)*2;
 int nRnd=d10()+nMod;

 if (nStr >= 23)
  return TRUE;

 if (nStr < 15)
  return FALSE;

 else if (nRnd >= 14)
  return TRUE;

 return FALSE;
}
