int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest >= 2.1)
  return TRUE;

 return FALSE;
}
