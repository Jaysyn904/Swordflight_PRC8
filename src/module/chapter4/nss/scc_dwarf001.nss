//Check if PC is a dwarf
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  return TRUE;

 return FALSE;
}
