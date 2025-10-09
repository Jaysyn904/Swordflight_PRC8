int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"DRYADQUEST");

 if (nQuest==3)
  return TRUE;

 return FALSE;
}
