int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_warehouse");
 int nGold=GetGold(oPC);

 if (nGold < 4000)
  return FALSE;

 if (nQuest < 3)
  return FALSE;

 return TRUE;
}
