int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentGoodEvil(oPC);
 int nAlignB=GetAlignmentLawChaos(oPC);

 if (nAlignA != ALIGNMENT_EVIL)
  return FALSE;

 if (nAlignB != ALIGNMENT_LAWFUL)
  return FALSE;

 return TRUE;
}
