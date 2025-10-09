int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "zatbook001")))
     return TRUE;

 return FALSE;
}
