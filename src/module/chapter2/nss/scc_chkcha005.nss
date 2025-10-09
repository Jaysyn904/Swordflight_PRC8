/*Extremely Difficult Charisma Check
Returns true automatically if attribute is high enough (27+).
Medium-range attribute has a random chance of success:
26: c.89% chance of success.
24-25: c.78% chance of success
22-23: c.67% chance of success.
20-21: c.56% chance of success.
18-19: c.44% chance of success.
16-17: c.33% chance of success.
14-15: c.22% chance of success.
13: c.11% chance of success.
No chance of success if attribute is not significantly above average (i.e. > 12)*/

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nCha=GetAbilityScore(oPC,ABILITY_CHARISMA);
 int nMod=GetAbilityModifier(ABILITY_CHARISMA,oPC);
 int nRnd=Random(9)+nMod;

 if (nCha >= 27)
  return TRUE;

 if (nCha < 13)
  return FALSE;

 else if (nRnd >= 9)
  return TRUE;

 return FALSE;
}
