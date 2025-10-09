int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nDog=GetLocalInt(GetModule(),"BLINKCOUNT");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_animalship");

 if (nJournal >= 7)
  return FALSE;

 if (nDog >= 7)
  return TRUE;

 return FALSE;
}
