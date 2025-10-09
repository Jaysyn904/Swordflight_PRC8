int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_animalship");

 if (nJournal > 2)
  return TRUE;

 return FALSE;
}
