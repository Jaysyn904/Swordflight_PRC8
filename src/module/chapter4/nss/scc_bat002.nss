int StartingConditional()
{
 string sArea=GetStringLeft(GetTag(GetArea(OBJECT_SELF)),9);

 if (sArea=="ar_udarka")
  return TRUE;

 return FALSE;
}
