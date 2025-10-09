int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"woodstake001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
