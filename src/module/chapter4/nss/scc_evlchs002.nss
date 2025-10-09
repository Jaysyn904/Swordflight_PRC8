int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nAlignA != ALIGNMENT_EVIL)
  return TRUE;

 if (nAlignB != ALIGNMENT_CHAOTIC)
  return TRUE;

 return FALSE;
}
