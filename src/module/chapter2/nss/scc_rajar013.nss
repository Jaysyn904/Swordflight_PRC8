int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nThiefA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefA");
 int nThiefB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_thiefB");

 if (nThiefA < 3)
  return FALSE;

 if (nThiefB >= 1)
  return FALSE;

 return TRUE;
}
