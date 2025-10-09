int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_swordlore");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
