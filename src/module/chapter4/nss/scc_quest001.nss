int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sTag=GetTag(oArea);

 if (GetStringLeft(sTag,11)=="ar_illusion")
  return TRUE;

 return FALSE;
}
