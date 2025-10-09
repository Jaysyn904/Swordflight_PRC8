int StartingConditional()
{
 object oSchnel=GetObjectByTag("schnella001");
 object oMod=GetModule();
 int nCheck=GetLocalInt(oMod,"SCHNELSEARCH");

 if (GetAssociateType(oSchnel) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nCheck==TRUE)
  return FALSE;

 return TRUE;
}
