int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 5)
  return FALSE;

 return TRUE;
}
