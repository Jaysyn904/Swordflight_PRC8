int StartingConditional()
{
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);
 string sTag=GetTag(OBJECT_SELF);
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (sTag=="shandar001")
  oDoor=GetObjectByTag("dr_firecom003");

 else if (sTag=="delshera001")
  oDoor=GetObjectByTag("dr_cdesdungeon203");

 if (sTag=="shandar001" && nCount < 2)
  return FALSE;

 if (GetIsObjectValid(oDoor) && GetLocked(oDoor))
  return TRUE;

 return FALSE;
}
