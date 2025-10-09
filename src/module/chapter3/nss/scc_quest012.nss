int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest >= 3.1)
  return TRUE;

 return FALSE;
}
