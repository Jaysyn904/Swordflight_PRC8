int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_bandit016");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return FALSE;

 if (GetLocked(oDoor))
  return TRUE;

 return FALSE;
}
