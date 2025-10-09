int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "waterbarrel001")))
     return TRUE;

 return FALSE;
}
