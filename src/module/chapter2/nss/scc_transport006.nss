int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SLUMAREA");

 if (sTag=="calimport006")
  return FALSE;

 if (nOpen > 0)
  return TRUE;

 return FALSE;
}
