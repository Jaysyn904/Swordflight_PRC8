int StartingConditional()
{
 object oMaz=GetObjectByTag("mazara001");
 int nMaz=GetLocalInt(GetModule(),"MAZARA");

 if (nMaz==1 &&GetAssociateType(oMaz) != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
