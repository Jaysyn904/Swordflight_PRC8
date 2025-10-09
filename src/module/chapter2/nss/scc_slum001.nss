int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_sewerdoor503");

 if (GetLocked(oDoor)==TRUE)
  return TRUE;

 return FALSE;
}
