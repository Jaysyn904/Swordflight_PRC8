int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(oPC));

 if (sArea=="ar_rndfarm002")
  return FALSE;

 return TRUE;
}
