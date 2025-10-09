int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nGood=GetAlignmentGoodEvil(oPC);
 int nLaw=GetAlignmentLawChaos(oPC);
 int nDone=GetLocalInt(GetModule(),"SHARALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nGood==ALIGNMENT_EVIL)
  return TRUE;

 if (nGood==ALIGNMENT_NEUTRAL && nLaw==ALIGNMENT_NEUTRAL)
  return TRUE;

 return FALSE;
}
