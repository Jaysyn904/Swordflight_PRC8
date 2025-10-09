int StartingConditional()
{
 object oSchnel=GetObjectByTag("schnella001");
 int nQuest=GetLocalInt(GetModule(),"SCHNELLAFOUND");

 if (GetAssociateType(oSchnel) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
