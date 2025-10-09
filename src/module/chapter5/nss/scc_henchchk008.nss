int StartingConditional()
{
 object oBfoot=GetObjectByTag("broadfoot002");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");

 if (GetAssociateType(oBfoot) == ASSOCIATE_TYPE_HENCHMAN && nHench==3)
  return TRUE;

 return FALSE;
}
