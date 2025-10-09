int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"RATCAPTIVE");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtC");

 if (nJournal >= 4)
  return FALSE;

 if (nQuest >= 1)
  return TRUE;

 return FALSE;
}
