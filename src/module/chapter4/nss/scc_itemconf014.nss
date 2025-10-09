int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 int nCount=GetLocalInt(oItem,"PDKCOUNT");

 if (nCount > 2)
  return TRUE;

 return FALSE;
}
