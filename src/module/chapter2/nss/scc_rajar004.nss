int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nThief=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefA");
 int nAssassin=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_assassinA");

 if (nThief >= 1)
  return FALSE;

 if (nAssassin >= 1)
  return FALSE;

 return TRUE;
}
