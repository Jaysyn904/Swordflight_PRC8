int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"RATCAPTIVE");

 if (nQuest == 1)
  return TRUE;

 return FALSE;
}
