int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hrbrship");

 if (nQuest==4)
  return TRUE;

 if (nQuest==5)
  return TRUE;

 if (nQuest==6)
  return TRUE;

 return FALSE;
}
