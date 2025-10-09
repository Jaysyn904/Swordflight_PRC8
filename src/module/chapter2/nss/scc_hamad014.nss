int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_descamp");

 if (nQuest==9)
  return TRUE;

 return FALSE;
}
