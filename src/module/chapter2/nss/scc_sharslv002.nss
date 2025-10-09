int StartingConditional()
{
 int nSell=GetLocalInt(OBJECT_SELF,"SELL");

 if (nSell==1)
  return TRUE;

 return FALSE;
}
