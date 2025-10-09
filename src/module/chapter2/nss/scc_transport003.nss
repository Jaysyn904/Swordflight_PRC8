int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"WATCHHQAREA");

 if (sTag=="calimport003")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
