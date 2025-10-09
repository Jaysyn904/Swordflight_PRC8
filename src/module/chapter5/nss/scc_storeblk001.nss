int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE2");

 if (nDone==TRUE)
  return FALSE;

 if (nAlign==ALIGNMENT_GOOD)
  return FALSE;

 return TRUE;
}
