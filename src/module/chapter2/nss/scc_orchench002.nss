int StartingConditional()
{
 object oHran=GetObjectByTag("hrangarak001");
 int nAscA=GetAssociateType(oHran);
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return FALSE;

 if (nAscA==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
