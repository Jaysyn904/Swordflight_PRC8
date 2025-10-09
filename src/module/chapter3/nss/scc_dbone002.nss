int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dghost");

 if (nQuest < 1)
  return FALSE;

 if (nAlign==ALIGNMENT_EVIL)
  return TRUE;

 return FALSE;
}
