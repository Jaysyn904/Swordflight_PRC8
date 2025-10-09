int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");

 if (nJournal==10)
  return FALSE;

 if (nJournal==11)
  return FALSE;

 if (nJournal >=13)
  return FALSE;

 if (nJournal > 6)
  return TRUE;

 return FALSE;
}
