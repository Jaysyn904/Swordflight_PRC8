int StartingConditional()
{
 object oDoor=GetNearestObjectByTag("dr_jail001");

 if (!GetIsObjectValid(oDoor) || GetObjectType(oDoor) != OBJECT_TYPE_DOOR
     || !GetIsOpen(oDoor))
  return FALSE;

 return TRUE;
}
