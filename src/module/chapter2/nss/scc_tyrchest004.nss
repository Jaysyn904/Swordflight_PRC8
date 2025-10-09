int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"LOCKCOUNT");

 if (nCount==3)
  return TRUE;

 return FALSE;
}
