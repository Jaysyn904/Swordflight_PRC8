//Check if PC is a Paladin, and is unfallen (i.e., is still Lawful Good)
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetAlignmentGoodEvil(oPC) != ALIGNMENT_GOOD)
  return FALSE;

 if (GetAlignmentLawChaos(oPC) != ALIGNMENT_LAWFUL)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) < 1)
  return FALSE;

 return TRUE;
}
