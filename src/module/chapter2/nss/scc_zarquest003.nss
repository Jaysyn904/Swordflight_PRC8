int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");

 if (nJournal==4)
  return TRUE;

 return FALSE;
}
