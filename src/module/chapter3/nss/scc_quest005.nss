int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest==1.3)
  return TRUE;

 return FALSE;
}
