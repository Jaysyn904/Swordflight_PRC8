int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SEWERAREA1");

 if (sTag=="sewer001")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
