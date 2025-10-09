int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"LOCKCOUNT");

 if (nCount==2)
  return TRUE;

 return FALSE;
}
