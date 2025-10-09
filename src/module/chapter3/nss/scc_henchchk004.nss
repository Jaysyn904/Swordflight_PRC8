int StartingConditional()
{
 object oGol=GetObjectByTag("golemdf002");

 if (GetAssociateType(oGol) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
