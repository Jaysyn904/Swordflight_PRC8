int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE2");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
