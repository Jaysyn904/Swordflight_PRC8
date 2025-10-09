int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"tyrring002");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
