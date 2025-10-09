int StartingConditional()
{
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE");

 if (nAmmo >= 7)
  return FALSE;

 return TRUE;
}
