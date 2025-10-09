int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(OBJECT_SELF);
 string sID=GetTag(oArea);
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (sID != "ar_zazspur003")
  return FALSE;

 if (nCount != 1)
  return FALSE;

 return TRUE;
}
