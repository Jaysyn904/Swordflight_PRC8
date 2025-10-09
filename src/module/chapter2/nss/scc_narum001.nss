int StartingConditional()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (nQuest < 2)
  return FALSE;

 if (nTalk==2)
  return TRUE;

 return FALSE;
}
