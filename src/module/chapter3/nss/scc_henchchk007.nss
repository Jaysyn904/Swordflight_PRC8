int StartingConditional()
{;
 object oBrna=GetObjectByTag("broadfoot002");

 if (GetAssociateType(oBrna) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
