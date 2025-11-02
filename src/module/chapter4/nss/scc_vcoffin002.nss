int StartingConditional()
{
 object oSpear=GetItemPossessedBy(GetPCSpeaker(),"vampkiller001");

 if (GetIsObjectValid(oSpear))
  return TRUE;

 return FALSE;
}
