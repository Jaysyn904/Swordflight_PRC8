int StartingConditional()
{
 int nQuest=GetLocalInt(GetModule(),"TELUMAR");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCount < 1)
  return FALSE;

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
