int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SEWERAREA3");

 if (sTag=="sewer003")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
