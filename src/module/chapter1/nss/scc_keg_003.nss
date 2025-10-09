int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetIsObjectValid(GetItemPossessedBy(oPC,"poisonvial001")))
  return TRUE;

 return FALSE;
}
