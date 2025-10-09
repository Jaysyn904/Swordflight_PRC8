int StartingConditional()
{
 int nDragon=GetLocalInt(GetModule(),"DRAGONQUEST");

 if (nDragon > 2)
  return TRUE;

 return FALSE;
}
