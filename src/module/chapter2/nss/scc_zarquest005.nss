int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"inaspaper002");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
