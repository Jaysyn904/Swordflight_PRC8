int StartingConditional()
{
 int nHorse=GetLocalInt(OBJECT_SELF,"ACTIVEHORSE");
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nPrice=GetLocalInt(OBJECT_SELF,"GOLDTAKE");

 if (nHorse==TRUE)
  return FALSE;

 if (nGold < nPrice)
  return FALSE;

 return TRUE;
}
