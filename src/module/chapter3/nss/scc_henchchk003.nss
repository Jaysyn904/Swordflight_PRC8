int StartingConditional()
{
 object oKrzb=GetObjectByTag("korzob001");

 if (GetAssociateType(oKrzb) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
