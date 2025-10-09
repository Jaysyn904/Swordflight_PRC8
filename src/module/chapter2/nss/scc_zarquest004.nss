int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"inaspaper001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
