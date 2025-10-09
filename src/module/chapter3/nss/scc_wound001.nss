int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nHPMax=GetMaxHitPoints(oPC);
 int nHPCur=GetCurrentHitPoints(oPC);

 if (nHPCur < nHPMax)
  return TRUE;

 return FALSE;
}
