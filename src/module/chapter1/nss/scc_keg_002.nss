int StartingConditional()
{
 int nDrinks=GetLocalInt(OBJECT_SELF,"DRINKS");

 if (nDrinks >3)
  return TRUE;

 return FALSE;
}
