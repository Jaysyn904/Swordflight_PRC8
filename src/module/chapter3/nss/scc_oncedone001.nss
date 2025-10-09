int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
