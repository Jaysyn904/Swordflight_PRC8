int StartingConditional()
{
 object oMod=GetModule();
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 object oTalu=GetObjectByTag("talu001");
 object oSnaj=GetObjectByTag("snajagh001");
 object oZag=GetObjectByTag("zagash001");
 int nBanter=GetLocalInt(oMod,"HENCHBANTER");
 int nQuest=GetLocalInt(oMod,"MAINQUEST");

 if (nBanter >= 1)
  return FALSE;

 if (nQuest != 1)
  return FALSE;

 if (GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN && GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
