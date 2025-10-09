int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest == 3.2)
  return TRUE;

 return FALSE;
}
