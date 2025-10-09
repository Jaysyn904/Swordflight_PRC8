int StartingConditional()
{
 //if (GetHasSpell(SPELLABILITY_AS_INVISIBILITY))
 if (GetHasFeat(FEAT_PRESTIGE_INVISIBILITY_1))
  return TRUE;

 return FALSE;
}
