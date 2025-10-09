int StartingConditional()
{
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE");

 if (nAmmo >= 10)
  return FALSE;

 return TRUE;
}
