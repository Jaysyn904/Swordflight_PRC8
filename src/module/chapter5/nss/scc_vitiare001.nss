int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_vitiare");

 if (nDone==TRUE)
  return FALSE;

 if (nQuest < 6)
  return TRUE;

 return FALSE;
}
