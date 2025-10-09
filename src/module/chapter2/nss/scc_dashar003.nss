int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oNote=GetItemPossessedBy(oPC,"rajarnote001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rajar");

 if (nJournal==4)
  return FALSE;

 if (GetIsObjectValid(oNote))
  return TRUE;

 return FALSE;
}
