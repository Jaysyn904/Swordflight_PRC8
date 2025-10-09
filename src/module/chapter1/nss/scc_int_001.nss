//Checks PC's intelligence
//Returns true automatically if intelligence is high enough (INT 15+).
//Medium-range intelligence has a random chance of success:
//INT 14: 75% chance of success.
//INT 12-13: 50% chance of success.
//INT 11: 25% chance of success.
//No chance of succes if intelligence is not above average (i.e. INT > 10)
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nInt=GetAbilityScore(oPC,ABILITY_INTELLIGENCE);
 int nMod=GetAbilityModifier(ABILITY_INTELLIGENCE,oPC);
 int nRnd=d4()+nMod;

 if (nInt >= 15)
  return TRUE;

 else if (nInt >= 11 && nRnd >= 4)
  return TRUE;


 return FALSE;
}
