int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"dungeonpass001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
