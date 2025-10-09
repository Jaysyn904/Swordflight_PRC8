int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 string sArea=GetTag(oArea);

 if (sArea=="ar_nashkel001")
  return FALSE;

 return TRUE;
}
