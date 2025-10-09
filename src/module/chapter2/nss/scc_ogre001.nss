//Check if PC has an item whose string is stored on NPC Speaker
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oPieA=GetItemPossessedBy(oPC,"snack002");
 object oPieB=GetItemPossessedBy(oPC,"DessertPie");

 if (GetIsObjectValid(oPieA))
  return TRUE;

 if (GetIsObjectValid(oPieB))
  return TRUE;

 return FALSE;
}
