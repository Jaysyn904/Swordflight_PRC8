int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"HEADCOUNT");

 if (nCount > 0)
  return TRUE;

 return FALSE;
}
