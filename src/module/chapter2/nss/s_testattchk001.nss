//Medium Wisdom Check
//Returns true automatically if attribute is high enough (15+).
//Medium-range wisdom has a random chance of success:
//14: 75% chance of success.
//12-13: 50% chance of success.
//11: 25% chance of success.
//No chance of success if attribue is not above average (i.e. > 10)

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nRnd=d4()+nMod;

 if (nWis >= 15)
  return TRUE;

 else if (nWis >= 11 && nRnd >= 4)
 //d8() & 8 & x2: 16-17: 87.5% 14-15: 62.5% 12-13: 37.5% 11: 12.5%
  return TRUE;


 return FALSE;
}

/*Difficult Wisdom Check
//Returns true automatically if wisdom is high enough (WIS 19+).
//Medium-range wisdom has a random chance of success:
//WIS 18: 90% chance of success.
//WIS 16-17: 70% chance of success.
//WIS 14-15: 50% chance of success.
//WIS 12-13: 30% chance of success.
//WIS 11: 10% chance of success.
//No chance of success if wisdom is not above average (i.e. WIS > 10)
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
}*/
