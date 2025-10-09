int StartingConditional()
{
 string sArea=GetStringLeft(GetTag(GetArea(OBJECT_SELF)),9);

 if (sArea=="ar_udarkb")
  return TRUE;

 return FALSE;
}
