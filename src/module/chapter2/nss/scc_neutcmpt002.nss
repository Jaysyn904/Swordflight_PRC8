//Checks if alignment is compatible with a Lawful Neutral Power, ie., LG, LN, TN, or LE
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood==ALIGNMENT_NEUTRAL && nLaw != ALIGNMENT_CHAOTIC)
  return TRUE;

 if (nGood==ALIGNMENT_GOOD && nLaw == ALIGNMENT_LAWFUL)
  return TRUE;

 if (nGood==ALIGNMENT_EVIL && nLaw == ALIGNMENT_LAWFUL)
  return TRUE;

 return FALSE;
}
