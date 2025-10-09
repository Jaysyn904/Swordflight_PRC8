int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_perform");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bounty");
 int nQuestC=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_rndfarm");

 if (nQuestA < 2)
  return FALSE;

 if (nQuestB < 2)
  return FALSE;

 if (nQuestC < 2)
  return FALSE;

 return TRUE;
}
