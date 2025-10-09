int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"tarshalring001"); //GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"TARSHCOUNT");
 int nATT=GetLocalInt(oItem,"TARSHFIREDONE");

 if (nCount > 2)
  return FALSE;

 if (nATT==TRUE)
  return FALSE;

 return TRUE;
}
