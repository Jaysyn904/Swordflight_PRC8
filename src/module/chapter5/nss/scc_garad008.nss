int StartingConditional()
{
 object oGar=GetObjectByTag("garad001");
 int nCount=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nCount==TRUE)
  return FALSE;

 if (GetAssociateType(oGar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
