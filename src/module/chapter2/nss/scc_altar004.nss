int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);
 int nDone=GetLocalInt(GetModule(),"AZUTHALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nGood==ALIGNMENT_NEUTRAL && nLaw != ALIGNMENT_CHAOTIC)
  return TRUE;

 if (nGood==ALIGNMENT_GOOD && nLaw == ALIGNMENT_LAWFUL)
  return TRUE;

 if (nGood==ALIGNMENT_EVIL && nLaw == ALIGNMENT_LAWFUL)
  return TRUE;

 return FALSE;
}
