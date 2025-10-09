/*Difficult Wisdom Check - this version made more random
Returns true automatically if attribute is high enough (21+).
Medium-range attribute has a random chance of success:
20: c.92% chance of success.
18-19: 75% chance of success.
16-17: c.58% chance of success.
14-15: c.42% chance of success.
12-13: 25% chance of success.
11: c.8% chance of success.
No chance of success if attribute is not above average (i.e. > 10)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nInt=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC)*2;
 int nWild=Random(5)+1;
 int nRnd=d12()+nMod;

 if (nWild > 3)
  nRnd=nRnd+d4();

 else if (nWild > 1)
  return FALSE;

 if (nInt >= 21)
  return TRUE;

 if (nInt < 11)
  return FALSE;

 else if (nRnd >= 12)
  return TRUE;


 return FALSE;
}
