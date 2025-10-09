int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"rathacbook001")))
  return TRUE;

 return FALSE;
}
