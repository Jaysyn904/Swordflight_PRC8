int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "waterbarrel001")))
     return FALSE;

 return TRUE;
}
