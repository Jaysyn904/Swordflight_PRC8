/*Difficult Dexterity Check
Returns true automatically if attribute is high enough (29+).
Medium-range attribute has a random chance of success:
28: 90% chance of success.
26-27: 70% chance of success.
24-25: 50% chance of success.
22-23: 30% chance of success.
21: 10% chance of success.
No chance of success if attribute is not well above average (i.e. > 20)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAbl=GetAbilityScore(oPC,ABILITY_DEXTERITY);
 int nMod=GetAbilityModifier(ABILITY_DEXTERITY,oPC);
 float f10=IntToFloat(d10());
 float fMod=IntToFloat(nMod)*2.2;
 float fRnd=f10+fMod;

 if (nAbl >= 29)
  return TRUE;

 if (nAbl < 21)
  return FALSE;

 else if (fRnd >= 21.0)
  return TRUE;

 return FALSE;
}

//Previous difficulty level for this check:
/*Difficult Strength Check
Returns true automatically if attribute is high enough (23+).
Medium-range attribute has a random chance of success:
22: 90% chance of success
20-21: 70% chance of success.
18-19: 50% chance of success.
16-17: 30% chance of success.
15: 10% chance of success.
No chance of success if attribute is not well above average (i.e. > 14)*/

/*int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAbl=GetAbilityScore(oPC,ABILITY_STRENGTH);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC)*2;
 int nRnd=d10()+nMod;

 if (nAbl >= 23)
  return TRUE;

 if (nAbl < 15)
  return FALSE;

 else if (nRnd >= 14)
  return TRUE;

 return FALSE;
}*/
