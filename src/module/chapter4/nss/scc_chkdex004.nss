/*Very Difficult Dexterity Check
Returns true automatically if attribute is high enough (31+).
Medium-range attribute has a random chance of success:
30: 90% chance of success
28-29: 75% chance of success
26-27: 65% chance of success
24-25: 50% chance of success
22-23: 35% chance of success
21: 25% chance of success.
No chance of success if attribute is not well above average (i.e. > 20)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDex=GetAbilityScore(oPC,ABILITY_DEXTERITY);
 int nMod=GetAbilityModifier(ABILITY_DEXTERITY,oPC);
 float f20=IntToFloat(d20());
 float fMod=IntToFloat(nMod)*2.5;
 float fRnd=f20+fMod;

 if (nDex >= 31)
  return TRUE;

 if (nDex < 21)
  return FALSE;

 else if (fRnd >= 28.0)
  return TRUE;

 return FALSE;
}
