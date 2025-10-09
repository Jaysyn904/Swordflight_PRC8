int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_raythan");

 if (nQuest==6)
  return TRUE;

 if (nQuest==7)
  return TRUE;

 return FALSE;
}
