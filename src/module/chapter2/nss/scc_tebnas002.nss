int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");

 if (nQuest > 1)
  return TRUE;

 return FALSE;
}
