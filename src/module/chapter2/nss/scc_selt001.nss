int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"SELTDIR");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
