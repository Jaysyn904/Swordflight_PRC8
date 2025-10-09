int StartingConditional()
{
 string sArea=GetStringLeft(GetTag(GetArea(OBJECT_SELF)),8);

 if (sArea=="ar_cavea")
  return TRUE;

 return FALSE;
}
