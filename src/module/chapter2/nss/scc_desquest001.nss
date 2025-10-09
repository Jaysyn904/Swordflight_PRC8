int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_descamp");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nQuest < 7)
  return FALSE;

 if (nQuest > 8)
  return FALSE;

 if (nTalk > 0)
  return FALSE;

 return TRUE;
}
