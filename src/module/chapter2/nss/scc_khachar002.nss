int StartingConditional()
{
 int nReport=GetLocalInt(OBJECT_SELF,"REPORT");

 if (nReport==TRUE)
  return TRUE;

 return FALSE;
}
