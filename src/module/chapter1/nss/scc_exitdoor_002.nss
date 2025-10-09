int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");

 if (nJournal >= 9)
  return TRUE;

 return FALSE;
}
