int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"SCHNABARFOUND");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
