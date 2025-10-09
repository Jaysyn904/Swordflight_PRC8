int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_querzat");

 if (nJournal >= 1)
  return FALSE;

 return TRUE;
}
