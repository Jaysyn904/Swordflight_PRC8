int StartingConditional()
{
 object oMod=GetModule();
 int nQuestA=GetLocalInt(oMod,"KEZIBFOUND");
 int nQuestB=GetLocalInt(oMod,"SCHNABARFOUND");
 int nQuestC=GetLocalInt(oMod,"SCHNELLAFOUND");
 int nQuestD=GetLocalInt(oMod,"ZEBLIPFOUND");

 if (nQuestA != 2)
  return FALSE;

 if (nQuestB != 2)
  return FALSE;

 if (nQuestC != 2)
  return FALSE;

 if (nQuestD != 2)
  return FALSE;

 return TRUE;
}
