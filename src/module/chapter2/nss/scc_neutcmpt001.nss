//Checks if alignment is compatible with a True Neutral Power, ie., NG, LN, TN, CN or NE
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood==ALIGNMENT_NEUTRAL)
  return TRUE;

 if (nGood==ALIGNMENT_GOOD && nLaw == ALIGNMENT_NEUTRAL)
  return TRUE;

 if (nGood==ALIGNMENT_EVIL && nLaw == ALIGNMENT_NEUTRAL)
  return TRUE;

 return FALSE;
}
