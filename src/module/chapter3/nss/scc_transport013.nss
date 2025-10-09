int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");

 if (fQuest < 2.3)
  return FALSE;

 if (nDir==2)
  return TRUE;

 return FALSE;
}
