int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetItemPossessedBy(oPC,"stlnclstrod001")==OBJECT_INVALID)
  return FALSE;

 return TRUE;
}
