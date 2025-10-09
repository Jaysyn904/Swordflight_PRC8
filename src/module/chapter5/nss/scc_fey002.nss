int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"DRYADATTACK");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
