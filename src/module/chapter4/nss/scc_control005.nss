int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"SUMMONCOUNT");

 if (nCount > 11)
  return TRUE;

 return FALSE;
}
