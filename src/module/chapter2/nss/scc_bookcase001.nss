int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"READDONE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
