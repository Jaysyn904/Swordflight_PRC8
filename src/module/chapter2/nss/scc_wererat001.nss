int StartingConditional()
{
 int nTrap=GetLocalInt(GetArea(OBJECT_SELF),"RATTRAP");

 if (nTrap==3)
  return TRUE;

 return FALSE;
}
