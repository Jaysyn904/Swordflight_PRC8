int StartingConditional()
{
 int nCombat=GetLocalInt(OBJECT_SELF,"COMBAT");

 if (nCombat==TRUE)
  return TRUE;

 return FALSE;
}
