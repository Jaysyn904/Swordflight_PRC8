/*Difficult Constitution Check
Returns true automatically if attribute is high enough (25+).
Medium-range attribute has a random chance of success:
24: 90% chance of success
22-23: 70% chance of success
20-21: 50% chance of success.
18-19: 30% chance of success.
17: 10% chance of success.
No chance of success if attribute is not well above average (i.e. > 16)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nStr=GetAbilityScore(oPC,ABILITY_CONSTITUTION);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC)*2;
 int nRnd=d10()+nMod;

 if (nStr >= 25)
  return TRUE;

 if (nStr < 17)
  return FALSE;

 else if (nRnd > 15)
  return TRUE;

 return FALSE;
}
