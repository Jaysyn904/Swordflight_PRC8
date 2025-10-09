int StartingConditional()
{
 string sArea=GetStringLeft(GetTag(GetArea(OBJECT_SELF)),9);

 if (sArea=="ar_udarkd")
  return TRUE;

 return FALSE;
}
