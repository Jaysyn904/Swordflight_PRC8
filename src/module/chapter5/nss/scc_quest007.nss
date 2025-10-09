int StartingConditional()
{
 int nDragon=GetLocalInt(GetModule(),"DRAGONQUEST");

 if (nDragon < 5)
  return TRUE;

 return FALSE;
}
