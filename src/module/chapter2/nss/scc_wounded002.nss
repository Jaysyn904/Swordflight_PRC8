int StartingConditional()
{
 int nHitC=GetCurrentHitPoints();
 int nHitM=GetMaxHitPoints();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 3)
  return FALSE;

 if (nHitC < nHitM)
  return TRUE;

 return FALSE;
}
