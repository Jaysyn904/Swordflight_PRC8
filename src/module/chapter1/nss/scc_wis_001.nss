//Checks PC's wisdom
//Returns true automatically if wisdom is high enough (WIS 15+).
//Medium-range wisdom has a random chance of success:
//WIS 14: 75% chance of success.
//WIS 12-13: 50% chance of success.
//WIS 11: 25% chance of success.
//No chance of succes if wisdom is not above average (i.e. WIS > 10)
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nWis=GetAbilityScore(oPC,ABILITY_WISDOM);
 int nMod=GetAbilityModifier(ABILITY_WISDOM,oPC);
 int nRnd=d4()+nMod;

 if (nWis >= 15)
  return TRUE;

 else if (nWis >= 11 && nRnd >= 4)
  return TRUE;


 return FALSE;
}
