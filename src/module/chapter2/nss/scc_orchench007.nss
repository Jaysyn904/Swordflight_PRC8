int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_bborcA");
 object oHran=GetObjectByTag("hrangarak001");
 object oGun=GetObjectByTag("gunkruzelle001");
 int nAscA=GetAssociateType(oHran);
 int nAscB=GetAssociateType(oGun);
 int nLeave=GetLocalInt(OBJECT_SELF,"ORCLEAVE");

 if (nJournal != 5)
  return FALSE;

 if (nLeave==TRUE)
  return FALSE;

 if (nAscA != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 if (nAscB != ASSOCIATE_TYPE_HENCHMAN)
  return TRUE;

 return FALSE;
}
