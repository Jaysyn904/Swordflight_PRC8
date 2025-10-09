int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ogredungeon");

 if (nQuest==6)
  return TRUE;

 return FALSE;
}
