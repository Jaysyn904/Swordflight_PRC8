//Check if PC has a particular item
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");
 object oItem=GetItemPossessedBy(oPC,sTag);

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
