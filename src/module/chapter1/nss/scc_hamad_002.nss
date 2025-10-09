int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "qxletter001")))
     return TRUE;

 return FALSE;
}
