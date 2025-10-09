int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"NATHKAR");

 if (nQuest==3)
  return TRUE;

 return FALSE;
}
