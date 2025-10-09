int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oHead=GetItemPossessedBy(oPC,"leaderhead001");

 if (GetIsObjectValid(oHead))
  return TRUE;

 return FALSE;
}
