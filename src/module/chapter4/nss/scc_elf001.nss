//Check if PC is an elf (we check for feats, rather than racial type directly, to get base race of polymorphed or shifted PCs).
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_KEEN_SENSE,oPC))
  return TRUE;

 return FALSE;
}
