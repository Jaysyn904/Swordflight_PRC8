int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);
 int nDone=GetLocalInt(GetModule(),"TYRALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nGood==ALIGNMENT_GOOD && nLaw != ALIGNMENT_CHAOTIC)
  return TRUE;

 if (nLaw==ALIGNMENT_LAWFUL && nGood != ALIGNMENT_EVIL)
  return TRUE;

 return FALSE;
}
