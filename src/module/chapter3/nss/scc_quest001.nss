int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest > 0.4)
  return TRUE;

 return FALSE;
}
