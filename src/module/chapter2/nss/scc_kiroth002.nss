int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_poet");

 if (nJournal >= 1)
  return FALSE;

 return TRUE;
}
