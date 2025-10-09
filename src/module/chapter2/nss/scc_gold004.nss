int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nTake=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (nGold < nTake)
  return FALSE;

 return TRUE;
}
