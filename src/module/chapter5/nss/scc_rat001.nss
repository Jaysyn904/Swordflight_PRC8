int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"RATDEPART");

 if (nQuest==TRUE)
  return TRUE;

 return FALSE;
}
