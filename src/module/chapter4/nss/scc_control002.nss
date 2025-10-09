int StartingConditional()
{
 int nDoneA=GetLocalInt(OBJECT_SELF,"DONEA");
 int nDoneB=GetLocalInt(OBJECT_SELF,"DONEB");
 int nDoneC=GetLocalInt(OBJECT_SELF,"DONEC");
 int nDoneD=GetLocalInt(OBJECT_SELF,"DONED");
 int nRnd=Random(5)+1;

 if (nDoneA==FALSE)
  return FALSE;

 if (nDoneB==FALSE)
  return FALSE;

 if (nDoneC==FALSE)
  return FALSE;

 if (nDoneD==FALSE)
  return FALSE;

 if (nRnd==5)
  return TRUE;

 return FALSE;
}
