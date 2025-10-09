//Check if compatible w/Lawful Evil Power, i.e., Lawful or Neutral Evil, or Lawful Neutral
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentLawChaos(oPC);
 int nAlignB=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(GetModule(),"LADGRALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nAlignA==ALIGNMENT_CHAOTIC)
  return FALSE;

 if (nAlignB==ALIGNMENT_GOOD)
  return FALSE;

 if (nAlignA==ALIGNMENT_NEUTRAL && nAlignB != ALIGNMENT_EVIL)
  return FALSE;

 return TRUE;
}
