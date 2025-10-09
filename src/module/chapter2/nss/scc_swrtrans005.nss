int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SEWERAREA5");

 if (sTag=="sewer005")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
