int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SWRTARANAREA");

 if (sTag=="specsewer002")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
