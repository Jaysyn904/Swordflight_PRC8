int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"cultbook001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_cultbook");

 if (nJournal < 1)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
