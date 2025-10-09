//Checks PC's intelligence (more difficult)
//Returns true automatically if intelligence is high enough (INT 17+).
//Medium-range intelligence has a random chance of success:
//INT 16: 75%
//INT 14-15: 50%
//INT 12-13: 25%
//No chance of succes if intelligence is not noticeably above average (i.e. INT >= 12)4
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nInt=GetAbilityScore(oPC,ABILITY_INTELLIGENCE);
 int nMod=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC)*2;
 int nRnd=d8()+nMod;

 if (nInt >= 17)
  return TRUE;

 else if (nInt > 12 && nRnd > 8)
  return TRUE;


 return FALSE;
}
