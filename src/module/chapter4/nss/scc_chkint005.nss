/*Even More Difficult Intelligence Check
Returns true automatically if attribute is high enough (29+).
Medium-range attribute has a random chance of success:
28: 85% chance of success
26-27: 75% chance of success
24-25: 55% chance of success
22-23: 50% chance of success
20-21: 35% chance of success
18-19: 25% chance of success
17: 10% chance of success.
No chance of success if attribute is not well above average (i.e. > 16)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nStr=GetAbilityScore(oPC,ABILITY_INTELLIGENCE);
 int nMod=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 float f20=IntToFloat(d20());
 float fMod=IntToFloat(nMod)*2.5;
 float fRnd=f20+fMod;

 if (nStr >= 29)
  return TRUE;

 if (nStr < 17)
  return FALSE;

 else if (fRnd >= 26.0)
  return TRUE;

 return FALSE;
}
