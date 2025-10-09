int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dthshdw");
 object oHeadA=GetItemPossessedBy(oPC,"leaderhead001");
 object oHeadB=GetItemPossessedBy(oPC,"nadhead001");
 object oHeadC=GetItemPossessedBy(oPC,"mejhead001");
 object oHeadD=GetItemPossessedBy(oPC,"sdrhead001");

 if (nJournal==1)
  return TRUE;

 if (GetIsObjectValid(oHeadA))
  return TRUE;

 if (GetIsObjectValid(oHeadB))
  return TRUE;

 if (GetIsObjectValid(oHeadC))
  return TRUE;

 if (GetIsObjectValid(oHeadD))
  return TRUE;

 return FALSE;
}
