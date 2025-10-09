int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nThief=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefB");

 if (nThief < 1)
  return TRUE;

 return FALSE;

}
