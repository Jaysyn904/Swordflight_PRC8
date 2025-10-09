/*Difficult Wisdom Check
Mental attributes get slightly easier check because only specialized classes will tend to have enhancement items for them.
Returns true automatically if wisdom is high enough (WIS 19+).
Medium-range wisdom has a random chance of success:
18: 90% chance of success.
16-17: 70% chance of success.
14-15: 50% chance of success.
12-13: 30% chance of success.
11: 10% chance of success.
No chance of succes if wisdom is not above average (i.e. WIS > 10)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC)*2;
 int nRnd=d10()+nMod;

 if (nWis >= 19)
  return TRUE;

 if (nWis < 11)
  return FALSE;

 else if (nRnd >= 10)
  return TRUE;


 return FALSE;
}
