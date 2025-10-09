int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"rajarhead001");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
