int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nThiefA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefA");
 int nThiefB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefB");
 int nThiefC=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefC");

 if (nThiefA < 3)
  return FALSE;

 if (nThiefB < 3)
  return FALSE;

 if (nThiefC >= 1)
  return FALSE;

 return TRUE;
}
