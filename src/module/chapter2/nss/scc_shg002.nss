int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"corpseid001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
