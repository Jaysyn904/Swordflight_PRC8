int StartingConditional()
{
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 object oDoor=GetNearestObjectByTag(sDoor);

 if (GetIsObjectValid(oDoor) && GetLocked(oDoor))
  return TRUE;

 return FALSE;
}
