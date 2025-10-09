int StartingConditional()
{
 object oMod=GetModule();
 int nHist=GetLocalInt(oMod,"HENCHROGUE");

 if (nHist==1)
  return TRUE;

 return FALSE;
}
