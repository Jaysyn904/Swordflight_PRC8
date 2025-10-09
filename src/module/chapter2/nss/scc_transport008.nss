int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"GATEAREA");

 if (sTag=="calimport008")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
