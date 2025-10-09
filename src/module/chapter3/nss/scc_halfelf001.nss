//Check if PC is a half-elf (we check for feats, rather than racial type directly, to get base race of polymorphed or shifted PCs).
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_PARTIAL_SKILL_AFFINITY_SPOT,oPC))
  return TRUE;

 return FALSE;
}
