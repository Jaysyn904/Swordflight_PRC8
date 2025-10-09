int StartingConditional()
{
 int nDoneA=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"ONCEDONE2");
 int nDoneC=GetLocalInt(OBJECT_SELF,"ONCEDONE3");

 if (nDoneA==FALSE)
  return FALSE;

 if (nDoneB==FALSE)
  return FALSE;

 if (nDoneC==FALSE)
  return FALSE;

 return TRUE;
}
