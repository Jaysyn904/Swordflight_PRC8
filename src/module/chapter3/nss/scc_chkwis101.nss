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

 if (GetLocalInt(OBJECT_SELF,"REWARDDONE")==TRUE)
  return FALSE;

 if (nWis >= 15)
  return TRUE;

 else if (nWis >= 11 && nRnd >= 4)
  return TRUE;


 return FALSE;
}
