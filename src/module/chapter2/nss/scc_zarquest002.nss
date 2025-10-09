int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_inasletter");

 if (nJournal==2)
  return TRUE;

 if (nJournal==3)
  return TRUE;

 return FALSE;
}
