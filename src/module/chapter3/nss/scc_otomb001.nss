int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag="elfhead001";

 if (GetItemPossessedBy(oPC,sTag)==OBJECT_INVALID)
  return FALSE;

 return TRUE;
}
