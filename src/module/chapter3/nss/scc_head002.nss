int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"pricehead001");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
