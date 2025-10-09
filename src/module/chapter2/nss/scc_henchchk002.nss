int StartingConditional()
{
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");

 if (GetIsObjectValid(oBar) && !GetIsDead(oBar) && GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oTalu) && !GetIsDead(oTalu) && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oSnaj) && !GetIsDead(oSnaj) && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oZag) && !GetIsDead(oZag) && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
