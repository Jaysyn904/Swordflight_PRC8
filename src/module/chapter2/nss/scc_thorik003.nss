int StartingConditional()
{
 int nSmith=GetLocalInt(OBJECT_SELF,"SMITHING");

 if (nSmith==3)
  return TRUE;

 return FALSE;
}
