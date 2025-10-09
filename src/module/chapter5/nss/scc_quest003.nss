int StartingConditional()
{
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 object oGund=GetObjectByTag("gund001");
 int nAsc=GetAssociateType(oGund);

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  return FALSE;

 if (fQuest==1.9)
  return TRUE;

 return FALSE;
}
