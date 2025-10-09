int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"LORECOUNT");

 if (nCount==2)
  return TRUE;

 return FALSE;
}
