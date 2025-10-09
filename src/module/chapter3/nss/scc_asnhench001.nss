int StartingConditional()
{
 //if (GetHasSpell(SPELLABILITY_AS_GHOSTLY_VISAGE))
 if (GetHasFeat(FEAT_PRESTIGE_SPELL_GHOSTLY_VISAGE))
  return TRUE;

 return FALSE;
}
