int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(oPC,"wrinnkey001");
 object oDoor=GetObjectByTag("dr_wrinn016");

 if (GetIsObjectValid(oKey))
  return TRUE;

 if (GetLocked(oDoor)==FALSE)
  return TRUE;

 return FALSE;
}
