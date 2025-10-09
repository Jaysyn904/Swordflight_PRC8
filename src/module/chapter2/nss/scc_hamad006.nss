int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuest==4)
  return TRUE;

 return FALSE;
}
