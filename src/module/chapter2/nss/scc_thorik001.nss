int StartingConditional()
{
 int nSpecitem=GetLocalInt(OBJECT_SELF,"SPECITEM");

 if (nSpecitem==TRUE)
  return TRUE;

 return FALSE;
}
