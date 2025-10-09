int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"DRYADQUEST");

 if (nQuest > 1)
  return TRUE;

 return FALSE;
}
