int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zefsword");

 if (nQuest > 1)
  return FALSE;

 return TRUE;
}
