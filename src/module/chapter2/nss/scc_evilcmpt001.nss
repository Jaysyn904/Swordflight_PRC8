//Checks if alignment is compatible with a Neutral Evil Power, ie., CN, LE, NE or CE
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);

 if (nGood==ALIGNMENT_EVIL)
  return TRUE;

 if (nGood==ALIGNMENT_NEUTRAL && nLaw==ALIGNMENT_NEUTRAL)
  return TRUE;

 return FALSE;
}
