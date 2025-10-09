int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oBook=GetItemPossessedBy(oPC,"bgbook003");

 if (GetIsObjectValid(oBook))
  return TRUE;

 return FALSE;
}
