//Checks PC's strength (more difficult)
//Returns true automatically if strength is high enough (STR 17+).
//Medium-range strength has a random chance of success:
//STR 16: 75%
//STR 14-15: 50%
//STR 12-13: 25%
//No chance of success if strength is not noticeably above average (i.e. STR > 12)
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nStr=GetAbilityScore(oPC,ABILITY_STRENGTH);
 int nMod=GetAbilityModifier(ABILITY_STRENGTH,oPC)*2;
 int nRnd=d8()+nMod;

 if (nStr >= 17)
  return TRUE;

 else if (nStr > 12 && nRnd > 8)
  return TRUE;


 return FALSE;
}
