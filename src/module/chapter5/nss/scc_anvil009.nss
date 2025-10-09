int StartingConditional()
{
 int nUpgrade=GetLocalInt(OBJECT_SELF,"UPGRADE");
 int nAmmo=GetLocalInt(OBJECT_SELF,"AMMOMADE");

 if (nUpgrade < 6)
  return FALSE;

 if (nAmmo < 7)
  return FALSE;

 return TRUE;
}
