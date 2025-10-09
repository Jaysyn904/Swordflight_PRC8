//Checks if alignment is compatible with a Lawful Good Power, ie., LG, NG, or LN
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood==ALIGNMENT_GOOD && nLaw != ALIGNMENT_CHAOTIC)
  return TRUE;

 if (nLaw==ALIGNMENT_LAWFUL && nGood != ALIGNMENT_EVIL)
  return TRUE;

 return FALSE;
}
