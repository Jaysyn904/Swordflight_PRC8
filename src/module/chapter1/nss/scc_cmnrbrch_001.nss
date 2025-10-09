int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "brooch001")))
     return TRUE;

 return FALSE;
}
