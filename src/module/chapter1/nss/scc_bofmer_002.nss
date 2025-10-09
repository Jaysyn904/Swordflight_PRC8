int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("sewerdoor003");

 if (GetLocked(oDoor))
  return TRUE;

 return FALSE;
}
