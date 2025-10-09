int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest==1.0)
  return TRUE;

 return FALSE;
}
