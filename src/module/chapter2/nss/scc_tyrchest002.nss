int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"LOCKCOUNT");

 if (nCount==1)
  return TRUE;

 return FALSE;
}
