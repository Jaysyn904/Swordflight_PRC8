int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 int nHorse=GetLocalInt(OBJECT_SELF,"HORSESEVEN");

 if (nHorse==TRUE)
  return FALSE;

 if (nGold < 1000)
  return FALSE;

 return TRUE;
}
