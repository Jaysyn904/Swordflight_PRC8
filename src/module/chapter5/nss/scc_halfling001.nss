//Check if PC is a halfling.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_GOOD_AIM,oPC))
  return TRUE;

 return FALSE;
}
