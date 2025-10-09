int StartingConditional()
{
 int nDoneA=GetLocalInt(OBJECT_SELF,"SUMMONDONE");
 int nDoneB=GetLocalInt(OBJECT_SELF,"SHOWDONE");
 int nDoneC=GetLocalInt(OBJECT_SELF,"ZAPDONE");
 object oDeva=GetObjectByTag("deva202");
 int ndr = d3(1);

 if (ndr > 1)
  return FALSE;

 if (nDoneA==TRUE)
  return FALSE;

 /*if (nDoneB==TRUE)
  return FALSE;

 if (nDoneC==TRUE)
  return FALSE;*/

 if (GetIsObjectValid(oDeva))
  return FALSE;

 return TRUE;
}
