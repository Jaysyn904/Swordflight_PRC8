int StartingConditional()
{
 object oChel=GetObjectByTag("chelys001");
 object oKorz=GetObjectByTag("korzob001");
 object oBfoot=GetObjectByTag("broadfoot002");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");

 if (GetAssociateType(oChel) != ASSOCIATE_TYPE_HENCHMAN && nHench==1)
  return TRUE;

 if (GetAssociateType(oKorz) != ASSOCIATE_TYPE_HENCHMAN && nHench==2)
  return TRUE;

 if (GetAssociateType(oBfoot) != ASSOCIATE_TYPE_HENCHMAN && nHench==3)
  return TRUE;

 return FALSE;
}
