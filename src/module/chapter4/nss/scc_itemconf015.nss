int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");
 int nATT=GetLocalInt(oItem,"PDKCASTDONE");

 if (nCount > 2)
  return FALSE;

 if (nATT==TRUE)
  return FALSE;

 return TRUE;
}
