//Check if PC has an item whose string is stored on NPC Speaker
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"watersummon001");
 int nCheck=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nCheck < 1)
  return FALSE;

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
