//Check if compatible w/Neutral Evil Power, i.e., True Neutral or any evil
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentLawChaos(oPC);
 int nAlignB=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(GetModule(),"SHARALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nAlignB==ALIGNMENT_EVIL)
  return TRUE;

 if (nAlignA==ALIGNMENT_NEUTRAL && nAlignB == ALIGNMENT_NEUTRAL)
  return TRUE;

 return TRUE;
}
