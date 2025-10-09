int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return FALSE;

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
