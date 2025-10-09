int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAssassin=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_assassinA");

 if (nAssassin < 1)
  return TRUE;

 return FALSE;
}
