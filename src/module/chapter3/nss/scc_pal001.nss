//Check if PC is an unfallen (i.e. Lawful Good) Paladin.
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood != ALIGNMENT_GOOD)
  return FALSE;

 if (nLaw != ALIGNMENT_LAWFUL)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
  return TRUE;

 return FALSE;
}
