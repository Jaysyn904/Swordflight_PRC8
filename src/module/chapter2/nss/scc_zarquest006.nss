int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"INASTALK");

 if (nDone==1)
  return TRUE;

 return FALSE;
}
