int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest < 4)
  return FALSE;

 return TRUE;
}
