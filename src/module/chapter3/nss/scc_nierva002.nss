int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");
 string sID=GetTag(GetArea(OBJECT_SELF));

 if (nQuest < 9)
  return FALSE;

 if (sID=="ar_ucave002")
  return TRUE;

 return FALSE;
}
