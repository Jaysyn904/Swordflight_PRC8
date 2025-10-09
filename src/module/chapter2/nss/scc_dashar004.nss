int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oNote=GetItemPossessedBy(oPC,"hoodnote001");

 if (GetIsObjectValid(oNote))
  return TRUE;

 return FALSE;
}
