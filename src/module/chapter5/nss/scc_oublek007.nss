//Check if PC has a particular item
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"orchead001");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
