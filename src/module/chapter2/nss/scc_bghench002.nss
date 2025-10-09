int StartingConditional()
{
 //if (GetHasSpell(SPELLABILITY_BG_CREATEDEAD))
 if (GetHasFeat(FEAT_SUMMON_UNDEAD))
  return TRUE;

 return FALSE;
}
