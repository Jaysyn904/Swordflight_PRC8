int StartingConditional()
{
 object oHran=GetObjectByTag("hrangarak001");
 int nAscA=GetAssociateType(oHran);

 if (nAscA==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
