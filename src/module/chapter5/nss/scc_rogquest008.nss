int StartingConditional()
{
 int nFix=GetLocalInt(OBJECT_SELF,"FIX");

 if (nFix > 1)
  return TRUE;

 return FALSE;
}
