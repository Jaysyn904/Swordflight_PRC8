int StartingConditional()
{
 object oQrd=GetObjectByTag("quord001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk != 2)
  return FALSE;

 if (GetAssociateType(oQrd) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
