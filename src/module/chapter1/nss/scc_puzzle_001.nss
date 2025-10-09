int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("ruindoor103");

 if (GetLocalInt(oDoor,"PCTALK") >= 1)
  return FALSE;

 return TRUE;
}
