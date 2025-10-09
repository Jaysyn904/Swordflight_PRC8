int StartingConditional()
{
 object oGund=GetObjectByTag("gund001");
 int nCount=GetLocalInt(OBJECT_SELF,"ONCEDONE2");

 if (nCount==TRUE)
  return FALSE;

 if (GetAssociateType(oGund) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
