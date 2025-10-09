/*Medium-Difficult Constitution Check
Returns true automatically if attribute is high enough (19+).
Medium-range attribute has a random chance of success:
18: 90% chance of success.
16-17: 70% chance of success.
14-15: 50% chance of success.
12-13: 30% chance of success.
11: 10% chance of success.
No chance of succes if attribute is not above average (i.e. > 10)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAtt=GetAbilityScore(oPC,ABILITY_CONSTITUTION);
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC)*2;
 int nRnd=d10()+nMod;

 if (nAtt >= 19)
  return TRUE;

 if (nAtt < 11)
  return FALSE;

 else if (nRnd >= 10)
  return TRUE;


 return FALSE;
}
