int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");

 if (nQuest < 9)
  return FALSE;

 return TRUE;
}
