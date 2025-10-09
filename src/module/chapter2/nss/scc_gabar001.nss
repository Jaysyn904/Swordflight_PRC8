int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(oPC,"ddinnkey001");
 object oDoor=GetObjectByTag("dr_ddinn010");

 if (GetIsObjectValid(oKey))
  return TRUE;

 if (GetLocked(oDoor)==FALSE)
  return TRUE;

 return FALSE;
}
