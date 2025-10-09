int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SCHOLARAREA");

 if (sTag=="calimport007")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
