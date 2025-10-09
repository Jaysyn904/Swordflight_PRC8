int StartingConditional()
{
 object oMod=GetModule();
 object oBar=GetObjectByTag("barghun001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nBanter=GetLocalInt(oMod,"HENCHBANTER");
 int nQuest=GetLocalInt(oMod,"MAINQUEST");

 if (nBanter >= 2)
  return FALSE;

 if (nQuest != 2)
  return FALSE;

 if (GetAssociateType(oBar) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (GetIsObjectValid(oKel) && !GetIsDead(oKel) && GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetIsObjectValid(oChel) && !GetIsDead(oChel) && GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
