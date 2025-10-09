int StartingConditional()
{
 object oBasement=GetObjectByTag("ar_zazspur004");
 int nStolen=GetLocalInt(oBasement,"STUFFSTOLEN");

 if (nStolen > 0)
  return FALSE;

 return TRUE;
}
