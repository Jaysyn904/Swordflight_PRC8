int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 750)
  return FALSE;

 return TRUE;
}
