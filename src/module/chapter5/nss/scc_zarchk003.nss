int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE3");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
