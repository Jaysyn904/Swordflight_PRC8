int StartingConditional()
{
 int nSell=GetLocalInt(GetObjectByTag("sharslave001"),"SELL");

 if (nSell == 2)
  return TRUE;

 return FALSE;
}
