int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oKey=GetItemPossessedBy(oPC,"innkey002");
 object oDoor=GetObjectByTag("dr_inncandle006");

 if (GetIsObjectValid(oKey))
  return TRUE;

 if (GetLocked(oDoor)==FALSE)
  return TRUE;

 return FALSE;
}
