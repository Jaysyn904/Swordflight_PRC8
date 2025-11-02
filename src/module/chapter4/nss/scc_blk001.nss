int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nBlk=GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC);
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nBlk < 1)
  return FALSE;

 if (nAlign==ALIGNMENT_GOOD)
  return FALSE;

 return TRUE;
}
