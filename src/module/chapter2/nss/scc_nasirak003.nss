int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"RATCAPTIVE");

 if (nQuest == 2)
  return TRUE;

 return FALSE;
}
