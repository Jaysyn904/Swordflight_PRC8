int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_firegiant");

 if (nQuestA < 1)
  return FALSE;

 if (nQuestB < 1)
  return FALSE;

 return TRUE;
}
