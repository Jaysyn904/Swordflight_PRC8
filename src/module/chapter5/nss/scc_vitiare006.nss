int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_vitiare");
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_sunkhome001")
  return FALSE;

 if (nQuest > 5)
  return TRUE;

 return FALSE;
}
