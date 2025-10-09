int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "gadaranletter001")))
     return TRUE;

 return FALSE;
}
