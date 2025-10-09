int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtA");
 int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtB");
 int nJournalC=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtC");

 if (nJournalA < 8)
  return FALSE;

 if (nJournalB < 5)
  return FALSE;

 if (nJournalC < 4)
  return FALSE;

 return TRUE;
}
