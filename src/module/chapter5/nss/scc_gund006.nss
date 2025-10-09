int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk > 0)
  return FALSE;

 if (fQuest==1.7)
  return TRUE;

 return FALSE;
}
