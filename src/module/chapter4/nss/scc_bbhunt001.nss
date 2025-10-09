int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_beholderband");
 object oBBA=GetItemPossessedBy(oPC,"beholdband001");
 object oBBB=GetItemPossessedBy(oPC,"beholdband002");
 object oBBC=GetItemPossessedBy(oPC,"beholdband003");

 if (nQuest < 1)
  return FALSE;

 if (GetIsObjectValid(oBBA))
  return TRUE;

 if (GetIsObjectValid(oBBB))
  return TRUE;

 if (GetIsObjectValid(oBBC))
  return TRUE;

 return FALSE;
}
