int StartingConditional()
{
 object oGar=GetObjectByTag("garad001");

 if (GetAssociateType(oGar) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
