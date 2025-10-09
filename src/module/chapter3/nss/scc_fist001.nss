//Check if PC likes to fight with his fists
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_IMPROVED_UNARMED_STRIKE,oPC))
  return TRUE;

 return FALSE;
}
