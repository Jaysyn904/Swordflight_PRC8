int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "samanrug001")))
     return TRUE;

 return FALSE;
}
