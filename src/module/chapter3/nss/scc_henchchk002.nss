int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oKrzb=GetObjectByTag("korzob001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oKrzb) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
