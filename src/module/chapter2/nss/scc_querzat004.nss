int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"qrztsupply001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
