int StartingConditional()
{
 object oMod=GetModule();
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest==3.5)
  return TRUE;

 return FALSE;
}
