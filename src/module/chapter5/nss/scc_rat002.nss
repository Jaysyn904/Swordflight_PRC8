int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"RATCOUNT");

 if (nQuest > 4)
  return TRUE;

 return FALSE;
}
