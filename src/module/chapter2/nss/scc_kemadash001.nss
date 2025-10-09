int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(oPC,"krakinnkey001");
 object oDoor=GetObjectByTag("dr_krakinn011");

 if (GetIsObjectValid(oKey))
  return TRUE;

 if (GetLocked(oDoor)==FALSE)
  return TRUE;

 return FALSE;
}
