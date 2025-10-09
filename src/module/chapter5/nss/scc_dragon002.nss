int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_EPIC_WILD_SHAPE_UNDEAD,oPC))
  return TRUE;

 return FALSE;
}
