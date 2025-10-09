int StartingConditional()
{
 object oMod=GetModule();
 int nQuestA=GetLocalInt(oMod,"KEZIBFOUND");
 int nQuestB=GetLocalInt(oMod,"SCHNABARFOUND");
 int nQuestC=GetLocalInt(oMod,"SCHNELLAFOUND");
 int nQuestD=GetLocalInt(oMod,"ZEBLIPFOUND");

 if (nQuestA==1)
  return TRUE;

 if (nQuestB==1)
  return TRUE;

 if (nQuestC==1)
  return TRUE;

 if (nQuestD==1)
  return TRUE;

 return FALSE;
}
