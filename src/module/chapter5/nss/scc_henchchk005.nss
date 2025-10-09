int StartingConditional()
{
 object oChel=GetObjectByTag("chelys001");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");

 if (GetAssociateType(oChel) == ASSOCIATE_TYPE_HENCHMAN && nHench==1)
  return TRUE;

 return FALSE;
}
