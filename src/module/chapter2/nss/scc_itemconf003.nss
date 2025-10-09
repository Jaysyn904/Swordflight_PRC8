int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_enhance");

 if (nJournal > 0)
  return TRUE;

 return FALSE;
}
