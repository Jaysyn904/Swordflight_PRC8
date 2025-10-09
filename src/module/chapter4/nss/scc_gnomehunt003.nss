int StartingConditional()
{
 object oMod=GetModule();
 int nQuest=GetLocalInt(oMod,"SCHNELLAFOUND");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
