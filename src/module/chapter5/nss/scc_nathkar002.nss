int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"NATHKAR");

 if (nQuest==4)
  return TRUE;

 return FALSE;
}
