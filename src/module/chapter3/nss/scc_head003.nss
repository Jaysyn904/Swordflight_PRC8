int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"pricehead003");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
