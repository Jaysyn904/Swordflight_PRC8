int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (nGold < nPrice)
  return FALSE;

 return TRUE;
}
