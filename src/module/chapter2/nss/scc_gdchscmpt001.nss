//Checks if alignment is compatible with a Chaotic Good Power, ie., NG, CG, or CN
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood==ALIGNMENT_GOOD && nLaw != ALIGNMENT_LAWFUL)
  return TRUE;

 if (nGood==ALIGNMENT_NEUTRAL && nLaw==ALIGNMENT_CHAOTIC)
  return TRUE;

 return FALSE;
}
