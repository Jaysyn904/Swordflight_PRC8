int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest==1.5)
  return TRUE;

 return FALSE;
}
