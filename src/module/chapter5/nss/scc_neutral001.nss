int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nAlign==ALIGNMENT_NEUTRAL)
  return TRUE;

 return FALSE;
}
