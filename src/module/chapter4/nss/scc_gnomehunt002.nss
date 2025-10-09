int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"KEZIBFOUND");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
