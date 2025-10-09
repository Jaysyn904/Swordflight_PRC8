int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"magiccloth001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
