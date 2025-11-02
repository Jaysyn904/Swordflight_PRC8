int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oSchnel=GetObjectByTag("schnella001");

 if (GetAssociateType(oZar) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oSchnel) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
