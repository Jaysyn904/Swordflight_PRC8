int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"FAILDONE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
