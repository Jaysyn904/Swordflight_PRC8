int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");

 if (nQuest==7)
  return TRUE;

 if (nQuest==8)
  return TRUE;

 return FALSE;
}
