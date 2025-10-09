//Check if PC has a particular item
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"monkhead001");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
