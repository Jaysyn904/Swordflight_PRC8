int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oNote=GetItemPossessedBy(oPC,"zarqnote001");

 if (GetIsObjectValid(oNote))
  return TRUE;

 return FALSE;
}
