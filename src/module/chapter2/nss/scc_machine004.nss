int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_machine");

 if (nJournal < 3)
  return TRUE;

 return FALSE;
}
