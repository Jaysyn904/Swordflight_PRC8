int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"sdrhead001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
