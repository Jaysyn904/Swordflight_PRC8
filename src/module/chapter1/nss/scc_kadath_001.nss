int StartingConditional()
{
 if (GetLocalInt(OBJECT_SELF,"PCTALK")==1 && GetTag(GetArea(OBJECT_SELF))=="kadathcamp001")
  return TRUE;

 return FALSE;
}
