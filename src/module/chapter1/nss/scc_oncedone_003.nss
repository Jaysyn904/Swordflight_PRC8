int StartingConditional()
{
  int nDone=GetLocalInt(GetArea(OBJECT_SELF),"INFODONE");

  if (nDone == TRUE)
  return FALSE;

 return TRUE;
}
