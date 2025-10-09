int StartingConditional()
{
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"GOLEMDONE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
