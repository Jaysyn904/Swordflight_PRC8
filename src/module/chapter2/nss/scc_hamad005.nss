int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"GOBLINQUEST");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
