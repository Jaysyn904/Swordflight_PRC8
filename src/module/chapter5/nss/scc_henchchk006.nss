int StartingConditional()
{
 object oKorz=GetObjectByTag("korzob001");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");

 if (GetAssociateType(oKorz) == ASSOCIATE_TYPE_HENCHMAN && nHench==2)
  return TRUE;

 return FALSE;
}
