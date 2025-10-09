int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oFlail=GetItemPossessedBy(oPC,"skelsmash202");

 if (GetIsObjectValid(oFlail))
  return TRUE;

 return FALSE;
}
