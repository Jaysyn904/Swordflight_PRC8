int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_vitiare");
 int nQuestB=GetLocalInt(OBJECT_SELF,"HARPPLOT");

 if (nQuestB > 0)
  return FALSE;

 if (nQuestA > 6)
  return TRUE;

 return FALSE;
}
