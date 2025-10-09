int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nTort=GetLocalInt(OBJECT_SELF,"TORTURE");

 if (nTort < 1)
  return FALSE;

 if (nCount==1)
  return TRUE;

 return FALSE;
}
