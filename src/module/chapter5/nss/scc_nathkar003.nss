int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"NATHKAR");

 if (nQuest==5)
  return TRUE;

 return FALSE;
}
