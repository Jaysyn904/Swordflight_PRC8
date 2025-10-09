int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_saman");

 if (nJournal >= 1 && nJournal < 3)
  return TRUE;

 return FALSE;
}
