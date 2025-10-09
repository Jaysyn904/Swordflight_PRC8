int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tyrswr");

 if (nJournal >= 4)
  return FALSE;

 if (GetLocalInt(OBJECT_SELF,"ONCEDONE")==TRUE)
  return FALSE;

 if (nJournal >= 1)
  return TRUE;

 return FALSE;
}
