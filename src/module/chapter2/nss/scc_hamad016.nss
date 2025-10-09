int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_swamp");

 if (nJournal >= 1)
  return FALSE;

 if (nQuest==3)
  return TRUE;

 return FALSE;
}
