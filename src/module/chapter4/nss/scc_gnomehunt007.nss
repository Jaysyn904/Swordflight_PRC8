int StartingConditional()
{
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oSchnel=GetObjectByTag("schnella001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nDone==TRUE)
  return FALSE;

 if (GetAssociateType(oSchnel) != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (nTalk==2)
  return TRUE;

 return FALSE;
}
