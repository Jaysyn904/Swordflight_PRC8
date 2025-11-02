//Check if have minimum strength for Very Difficult Check
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nStr=GetAbilityScore(oPC,ABILITY_STRENGTH);

 if (nStr < 21)
  return FALSE;

 return TRUE;
}
