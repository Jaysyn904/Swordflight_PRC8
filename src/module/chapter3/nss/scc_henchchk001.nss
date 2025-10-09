int StartingConditional()
{
 object oZar=GetObjectByTag("zarala001");
 object oJalk=GetObjectByTag("jalkesi001");

 if (GetAssociateType(oZar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oJalk) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
