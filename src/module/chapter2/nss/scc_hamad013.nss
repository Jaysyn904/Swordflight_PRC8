int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuestA=GetLocalInt(GetModule(),"SWAMPQUEST");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_descamp");

 if (nQuestB >= 1)
  return FALSE;

 if (nQuestA==1)
  return TRUE;

 return FALSE;
}
