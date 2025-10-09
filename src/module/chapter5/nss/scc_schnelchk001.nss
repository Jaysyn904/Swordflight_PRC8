int StartingConditional()
{
 object oSchnel=GetObjectByTag("schnella001");

 if (GetAssociateType(oSchnel) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
