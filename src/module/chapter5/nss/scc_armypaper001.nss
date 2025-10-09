int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
