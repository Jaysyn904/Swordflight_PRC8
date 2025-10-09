int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_EPIC_WILD_SHAPE_DRAGON,oPC))
  return TRUE;

 return FALSE;
}
