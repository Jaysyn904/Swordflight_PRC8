//Check if PC is NOT a dwarf
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  return FALSE;

 return TRUE;
}
