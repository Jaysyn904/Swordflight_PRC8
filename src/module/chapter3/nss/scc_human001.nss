//See if PC is human
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_QUICK_TO_MASTER,oPC))
  return TRUE;

 return FALSE;
}
