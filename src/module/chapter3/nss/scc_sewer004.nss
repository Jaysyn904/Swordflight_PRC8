int StartingConditional()
{
 int nQuest=GetLocalInt(OBJECT_SELF,"FIX");

 if (nQuest > 3)
  return TRUE;

 return FALSE;
}
