int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"nadhead001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
