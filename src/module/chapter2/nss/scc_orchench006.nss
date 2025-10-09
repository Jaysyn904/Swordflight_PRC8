int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA");
 int nLeave=GetLocalInt(OBJECT_SELF,"ORCLEAVE");

 if (nLeave==TRUE)
  return FALSE;

 if (nJournal > 4)
  return TRUE;

 return FALSE;
}
