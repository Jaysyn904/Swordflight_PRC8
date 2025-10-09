int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"DOCKAREA");

 if (sTag=="calimport005")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
