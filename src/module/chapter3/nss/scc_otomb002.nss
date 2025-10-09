int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sTag="gianthead001";

 if (GetItemPossessedBy(oPC,sTag)==OBJECT_INVALID)
  return FALSE;

 return TRUE;
}
