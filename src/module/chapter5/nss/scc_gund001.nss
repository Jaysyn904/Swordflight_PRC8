int StartingConditional()
{
 object oGund=GetObjectByTag("gund001");

 if (GetAssociateType(oGund) == ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
