int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_broadfoot");

 if (nQuest < 3)
  return FALSE;

 if (nTalk > 1)
  return FALSE;

 return TRUE;
}
