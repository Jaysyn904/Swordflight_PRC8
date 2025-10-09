int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 string sTag=GetTag(oArea);

 if (sTag=="spiderswamp007")
  return FALSE;

 return TRUE;
}
