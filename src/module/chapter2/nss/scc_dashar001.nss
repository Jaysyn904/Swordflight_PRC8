int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"hamadletter001")))
  return TRUE;

 return FALSE;
}
