int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_deva");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
