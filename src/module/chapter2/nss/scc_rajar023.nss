int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_assassinC");

 if (nJournal < 3)
  return FALSE;

 return TRUE;
}
