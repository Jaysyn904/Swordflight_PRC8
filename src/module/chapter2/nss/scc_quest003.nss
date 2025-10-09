int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest < 5)
  return FALSE;

 return TRUE;
}
