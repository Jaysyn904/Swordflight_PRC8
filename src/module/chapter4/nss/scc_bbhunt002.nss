int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"BBCOUNT");

 if (nCount < 3)
  return FALSE;

 return TRUE;
}
