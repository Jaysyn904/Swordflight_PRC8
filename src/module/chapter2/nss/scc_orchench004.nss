int StartingConditional()
{
 object oHran=GetObjectByTag("hrangarak001");
 object oGun=GetObjectByTag("gunkruzelle001");
 int nAscA=GetAssociateType(oHran);
 int nAscB=GetAssociateType(oGun);

 /*if (!GetIsObjectValid(oHran))
  return FALSE;

 if (!GetIsObjectValid(oGun))
  return FALSE;*/

 if (nAscA != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nAscB != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
