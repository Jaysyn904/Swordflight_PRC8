int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtA");

 if (nJournal < 4)
  return FALSE;

 if (nJournal < 7)
  return TRUE;

 return FALSE;
}
