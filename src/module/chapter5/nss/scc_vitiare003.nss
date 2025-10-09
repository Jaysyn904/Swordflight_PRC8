int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDoneA=GetLocalInt(GetObjectByTag("merchant003"),"ONCEDONE");
 int nDoneB=GetLocalInt(GetObjectByTag("merchant006"),"ONCEDONE");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_vitiare");
 int nRnd=Random(25)+1;

 if (nDoneA==FALSE)
  return FALSE;

 if (nDoneB==FALSE)
  return FALSE;

 if (nQuest > 2)
  return FALSE;

 if (nRnd==22)
  return TRUE;

 return FALSE;
}
