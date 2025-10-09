int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"guardnote001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
