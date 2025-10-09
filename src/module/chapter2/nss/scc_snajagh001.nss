int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_snajagh");

 if (nJournal < 1)
  return FALSE;

 if (nCount==5)
  return TRUE;

 return FALSE;
}
