int StartingConditional()
{
 object oMachine=GetNearestObjectByTag("pl_swrmachine003");
 int nQuest=GetLocalInt(oMachine,"FIX");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
