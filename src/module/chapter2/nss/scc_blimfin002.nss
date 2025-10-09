int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_machine");

 if (nJournal > 2 && nJournal < 5)
  return TRUE;

 return FALSE;
}
