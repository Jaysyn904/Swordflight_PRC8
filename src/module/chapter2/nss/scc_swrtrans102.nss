int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nOpen=GetLocalInt(GetModule(),"SWRTREASUREAREA");

 if (sTag=="specsewer001")
  return FALSE;

 if (nOpen==TRUE)
  return TRUE;

 return FALSE;
}
