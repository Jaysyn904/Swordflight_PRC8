int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"cfirenote001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
 }
