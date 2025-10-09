int StartingConditional()
{
 int nDH=GetLocalInt(OBJECT_SELF,"DISPLACEHIDE");
 int nDB=GetLocalInt(OBJECT_SELF,"DEVRBRAIN");
 int nGem=GetLocalInt(OBJECT_SELF,"DIAMOND");

 if (nDH==FALSE)
  return FALSE;

 if (nDB==FALSE)
  return FALSE;

 if (nGem==FALSE)
  return FALSE;

 return TRUE;
}
