int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_TURN_UNDEAD,oPC))
  return TRUE;

 return FALSE;
}
