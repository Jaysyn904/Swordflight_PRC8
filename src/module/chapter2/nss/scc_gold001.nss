int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);

 if (nGold < 500)
  return FALSE;

 return TRUE;
}
