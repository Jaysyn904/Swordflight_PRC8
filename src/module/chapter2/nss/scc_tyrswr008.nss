int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");

 if (nJournal > 6)
  return TRUE;

 return FALSE;
}
