int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"slavehead001")))
  return TRUE;

 return FALSE;
}
