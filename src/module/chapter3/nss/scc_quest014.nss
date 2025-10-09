int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

  if (fQuest >= 3.4)
  return TRUE;

 return FALSE;
}
