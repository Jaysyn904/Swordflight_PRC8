int StartingConditional()
{
 int nHitC=GetCurrentHitPoints();
 int nHitM=GetMaxHitPoints();

 if (nHitC < nHitM)
  return TRUE;

 return FALSE;
}
