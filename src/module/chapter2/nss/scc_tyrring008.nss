int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrring");

 if (nJournal==10)
  return TRUE;

 return FALSE;
}
