int StartingConditional()
{
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 string sTag=GetTag(GetArea(OBJECT_SELF));

 if (nTalk < 1)
  return FALSE;

 if (sTag=="khachestate001")
  return TRUE;

 return FALSE;
}
