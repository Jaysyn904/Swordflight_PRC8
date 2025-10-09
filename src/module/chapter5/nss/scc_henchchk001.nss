int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oGar=GetObjectByTag("garad001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
