int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_magicmaterial");

 if (nJournal > 0)
  return FALSE;

 return TRUE;
}
