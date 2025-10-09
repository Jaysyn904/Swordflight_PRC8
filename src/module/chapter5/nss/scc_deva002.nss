int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"TELUMAR");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
