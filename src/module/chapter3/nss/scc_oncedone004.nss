int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE4");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
