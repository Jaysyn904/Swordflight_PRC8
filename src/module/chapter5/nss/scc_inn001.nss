int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(oPC,"innkey001");
 object oDoor=GetObjectByTag("dr_inn004");

 if (GetIsObjectValid(oKey))
  return TRUE;

 if (GetLocked(oDoor)==FALSE)
  return TRUE;

 return FALSE;
}
