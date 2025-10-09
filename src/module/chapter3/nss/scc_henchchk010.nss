int StartingConditional()
{
 object oBrna=GetObjectByTag("broadfoot002");
 object oBrgo=GetObjectByTag("broadfoot001");

 if (GetAssociateType(oBrna) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oBrgo) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
