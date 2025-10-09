int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"MMORCQUEST");

 if (nQuest < 3)
  return TRUE;

 return FALSE;
}
