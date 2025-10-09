int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
