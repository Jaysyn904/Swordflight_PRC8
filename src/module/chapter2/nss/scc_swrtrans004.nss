int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SEWERAREA4");

 if (sTag=="sewer004")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
