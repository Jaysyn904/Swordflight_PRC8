int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrring");

 if (nJournal==7)
  return TRUE;

 return FALSE;
}
