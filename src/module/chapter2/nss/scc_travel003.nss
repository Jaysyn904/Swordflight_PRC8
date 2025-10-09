int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));

 if (sTag=="orcmtn001")
  return FALSE;

 return TRUE;
}
