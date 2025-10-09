int StartingConditional()
{
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"DOORDONE");

  if (nDone==TRUE)
   return TRUE;

 return FALSE;
}
