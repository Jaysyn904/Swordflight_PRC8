int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"DRYADQUEST");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
