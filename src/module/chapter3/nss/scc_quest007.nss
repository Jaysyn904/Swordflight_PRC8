int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest >= 2.0)
  return TRUE;

 return FALSE;
}
