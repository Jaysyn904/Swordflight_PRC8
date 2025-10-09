int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_kenemen");
 int nCount=GetLocalInt(OBJECT_SELF,"QUEST");

 if (nQuest==nCount)
  return TRUE;

 return FALSE;
}
