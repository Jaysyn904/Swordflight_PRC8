int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact001")))
     return TRUE;

 return FALSE;
}
