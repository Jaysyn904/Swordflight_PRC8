/*Very Difficult Constitution Check
Returns true automatically if attribute is high enough (33+).
Medium-range attribute has a random chance of success:
32: 90% chance of success
30-31: 75% chance of success
28-29: 65% chance of success
26-27: 50% chance of success
24-25: 40% chance of success
23: 25% chance of success.
No chance of success if attribute is not well above average (i.e. > 22)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAbl=GetAbilityScore(oPC,ABILITY_CONSTITUTION);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 float f20=IntToFloat(d20());
 float fMod=IntToFloat(nMod)*2.5;
 float fRnd=f20+fMod;

 if (nAbl >= 33)
  return TRUE;

 if (nAbl < 23)
  return FALSE;

 else if (fRnd > 30.0)
  return TRUE;

 return FALSE;
}
