int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");

 if (nJournal==1)
  return FALSE;

 if (nJournal > 2)
  return FALSE;

 return TRUE;
}
