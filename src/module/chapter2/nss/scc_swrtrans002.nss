int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SEWERAREA2");

 if (sTag=="sewer002")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
