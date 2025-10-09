int StartingConditional()
{
 int nRaise=GetLocalInt(OBJECT_SELF,"RAISED");

 if (nRaise > 0)
  return TRUE;

 return FALSE;
}
