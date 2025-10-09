int StartingConditional()
{
 int nBE=GetLocalInt(OBJECT_SELF,"BASILISKEYE");
 int nSI=GetLocalInt(OBJECT_SELF,"SLIMEICHOR");
 int nDB=GetLocalInt(OBJECT_SELF,"DEVRBRAIN");

 if (nBE==FALSE)
  return FALSE;

 if (nSI==FALSE)
  return FALSE;

 if (nDB==FALSE)
  return FALSE;

 return TRUE;
}
