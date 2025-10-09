//Check if compatible w/Chaotic Evil Power, i.e., Chaotic or Neutral Evil, or Chaotic Neutral
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlignA=GetAlignmentLawChaos(oPC);
 int nAlignB=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(GetModule(),"LOLTHALTAR");
 int nRnd=d3();

 if (nDone==TRUE)
  return FALSE;

 if (nRnd < 2)
  return FALSE;

 if (nAlignA==ALIGNMENT_LAWFUL)
  return FALSE;

 if (nAlignB==ALIGNMENT_GOOD)
  return FALSE;

 if (nAlignA==ALIGNMENT_NEUTRAL && nAlignB != ALIGNMENT_EVIL)
  return FALSE;

 return TRUE;
}
