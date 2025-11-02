int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oMap=GetItemPossessedBy(oPC,"umap003");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hidefort");

 if (nQuest > 2)
  return TRUE;

 if (GetIsObjectValid(oMap))
  return TRUE;

 return FALSE;
}
