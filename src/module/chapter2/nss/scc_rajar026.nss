int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wererat");

 if (nQuest==4)
  return TRUE;

 return FALSE;
}
