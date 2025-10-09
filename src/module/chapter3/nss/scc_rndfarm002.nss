int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sArea=GetTag(GetArea(oPC));

 if (sArea=="ar_rndfarm001")
  return FALSE;

 return TRUE;
}
