int StartingConditional()
{
 object oHran=GetObjectByTag("hrangarak001");
 int nAsc=GetAssociateType(oHran);

 if (GetIsObjectValid(oHran) && !GetIsDead(oHran) && nAsc==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
