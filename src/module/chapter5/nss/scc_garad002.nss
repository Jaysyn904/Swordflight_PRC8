int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"LORECOUNT");

 if (nCount==1)
  return TRUE;

 return FALSE;
}
