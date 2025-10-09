int StartingConditional()
{
 //if (GetHasSpell(SPELLABILITY_BG_BULLS_STRENGTH))
 if (GetHasFeat(FEAT_BULLS_STRENGTH))
  return TRUE;

 return FALSE;
}
