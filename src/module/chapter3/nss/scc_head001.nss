int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"pricehead002");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
