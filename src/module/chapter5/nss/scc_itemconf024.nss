int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"tarshalring001"); //GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"TARSHCOUNT");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nCount > 2 && nDone==TRUE)
  return TRUE;

 return FALSE;
}
