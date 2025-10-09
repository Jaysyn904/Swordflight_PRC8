int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_FAVORED_ENEMY_CONSTRUCT,oPC))
  return TRUE;

 return FALSE;
}
