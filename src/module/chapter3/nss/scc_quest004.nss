int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest==1.1)
  return TRUE;

 if (fQuest==1.2)
  return TRUE;

  if (fQuest==1.3)
  return TRUE;

 return FALSE;
}
