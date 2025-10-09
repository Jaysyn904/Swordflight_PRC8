int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_saman");

 if (nJournal >= 3)
  return FALSE;

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"samanletter001")))
  return TRUE;

 return FALSE;
}
