int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_assassinB");

 if (nJournal >= 1)
  return TRUE;

 return FALSE;
}
