int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest==1.9)
  return TRUE;

 if (fQuest==1.7)
  return TRUE;

 return FALSE;
}
