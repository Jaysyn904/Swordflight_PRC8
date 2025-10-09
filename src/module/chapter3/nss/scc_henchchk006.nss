int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oBrgo=GetObjectByTag("broadfoot001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oBrgo) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
