int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_saman");
 int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_undersea");

 if (nJournalA < 4)
  return FALSE;

 if (nJournalB > 1)
  return FALSE;

 return TRUE;
}
