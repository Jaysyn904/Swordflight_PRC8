int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"DRYADATTACK");

 if (nQuest > 0)
  return FALSE;

 return TRUE;
}
