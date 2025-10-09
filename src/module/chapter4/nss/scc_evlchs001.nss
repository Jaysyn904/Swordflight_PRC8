int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nAlignA != ALIGNMENT_EVIL)
  return FALSE;

 if (nAlignB != ALIGNMENT_CHAOTIC)
  return FALSE;

 return TRUE;
}
