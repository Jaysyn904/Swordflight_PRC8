int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nAC=GetLocalInt(oItem,"PDKACDONE");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");

 if (nCount > 2)
  return FALSE;

 if (nAC==TRUE)
  return FALSE;

 return TRUE;
}
