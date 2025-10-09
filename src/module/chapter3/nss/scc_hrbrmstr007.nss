int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_raythan");

 if (nQuest==3)
  return TRUE;

 return FALSE;
}
