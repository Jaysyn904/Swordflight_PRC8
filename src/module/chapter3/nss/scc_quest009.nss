int StartingConditional()
{
 object oMod=GetModule();
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nQuest=GetLocalInt(oMod,"BIGQUEST");

 if (nQuest==FALSE)
  return FALSE;

 if (fQuest >= 2.2)
  return TRUE;

 return FALSE;
}
