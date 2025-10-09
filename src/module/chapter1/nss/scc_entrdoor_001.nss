int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ruins");
 int nAsabi=GetLocalInt(GetModule(),"ASABIDEFEAT");

 if (nJournal >= 9 && nAsabi >= 30)
  return TRUE;

 return FALSE;
}
