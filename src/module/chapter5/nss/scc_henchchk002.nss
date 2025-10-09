int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");
 object oChel=GetObjectByTag("chelys001");
 object oKorz=GetObjectByTag("korzob001");
 object oBfoot=GetObjectByTag("broadfoot002");

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oGar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oChel) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oKorz) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oBfoot) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
