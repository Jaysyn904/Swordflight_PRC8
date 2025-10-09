int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nThief=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefA");

 if (nThief >= 1)
  return FALSE;

 return TRUE;
}
