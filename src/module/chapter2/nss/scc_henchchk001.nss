int StartingConditional()
{
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 return TRUE;
}
