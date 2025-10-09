int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nPlotA=GetLocalInt(OBJECT_SELF,"SEARCHDONE");
 int nPlotB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_wgloves");

 if (nPlotA==TRUE)
  return FALSE;

 if (nPlotB==1)
  return TRUE;

 return FALSE;
}
