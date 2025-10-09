int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE3");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
