int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtB");

 if (nJournal==2)
  return TRUE;

 if (nJournal==4)
  return TRUE;

 return FALSE;
}
