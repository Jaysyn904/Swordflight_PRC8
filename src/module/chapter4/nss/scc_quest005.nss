int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sTag=GetTag(oArea);

 if (sTag=="ar_illusion002")
  return TRUE;

 return FALSE;
}
