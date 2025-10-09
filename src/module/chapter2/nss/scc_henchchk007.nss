int StartingConditional()
{
 object oJal=GetObjectByTag("jalar001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  return FALSE;

 if (GetIsObjectValid(oJal) && !GetIsDead(oJal) && GetAssociateType(oJal)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
