int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_duergar");

 if (nQuest==1)
  return FALSE;

 if (nQuest==2)
  return FALSE;

 return TRUE;
}
