int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 100)
  return FALSE;

 return TRUE;
}
