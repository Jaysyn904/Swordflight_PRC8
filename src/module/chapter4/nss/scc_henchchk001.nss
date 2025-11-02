int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetAssociateType(oSchnel) == ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
