//Check if PC is an unfallen Paladin.
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nAlignA != ALIGNMENT_GOOD)
  return FALSE;

 if (nAlignB != ALIGNMENT_LAWFUL)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
  return TRUE;

 return FALSE;
}
