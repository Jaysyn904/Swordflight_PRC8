int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nLetter=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gadaran");
 int nDone=GetLocalInt(OBJECT_SELF,"GADDONE");

 if (nLetter==1 && nDone==FALSE)
  return TRUE;

 return FALSE;
}
