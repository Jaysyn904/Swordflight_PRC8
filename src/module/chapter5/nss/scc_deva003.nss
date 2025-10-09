int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"TELUMAR");

 if (nQuest < 1)
  return TRUE;

 return FALSE;
}
