int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentLawChaos(oPC);

 if (nAlign==ALIGNMENT_CHAOTIC)
  return TRUE;

 return FALSE;
}
