int StartingConditional()
{
 object oNierva=GetObjectByTag("nierva001");

 if (GetAssociateType(oNierva) == ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
