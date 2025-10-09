int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"ZEBLIPFOUND");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
