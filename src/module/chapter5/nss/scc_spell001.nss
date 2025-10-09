int StartingConditional()
{
 object oAlt;
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);

 if (sID=="002")
  oAlt=GetObjectByTag("pl_narcneen003");

 else if (sID=="003")
  oAlt=GetObjectByTag("pl_narcneen002");

 if (GetLocalInt(oAlt,"PCTALK") > 0)
  return TRUE;

 return FALSE;
}
