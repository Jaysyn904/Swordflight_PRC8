int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"notearanea001");

 if (GetIsObjectValid(oItem))
  return TRUE;

 return FALSE;
}
