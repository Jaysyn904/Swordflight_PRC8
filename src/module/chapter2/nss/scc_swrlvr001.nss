int StartingConditional()
{
 object oDoor=GetNearestObject(OBJECT_TYPE_DOOR);

 if (GetIsOpen(oDoor))
  return FALSE;

 return TRUE;
}
