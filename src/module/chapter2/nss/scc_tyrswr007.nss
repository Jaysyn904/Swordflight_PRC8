int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");

 if (nJournal==13)
  return TRUE;

 if (nJournal > 9)
  return FALSE;

 if (nJournal > 3)
  return TRUE;

 return FALSE;
}
