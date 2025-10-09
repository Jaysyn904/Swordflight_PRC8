int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"HORSECOUNT");

 if (nCount >= 12)
  return TRUE;

 return FALSE;
}
