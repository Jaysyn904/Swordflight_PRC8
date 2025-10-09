int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_bandit016");

 if (GetLocked(oDoor))
  return TRUE;

 return FALSE;
}
