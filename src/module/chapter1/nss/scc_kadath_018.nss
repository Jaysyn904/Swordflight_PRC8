int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact008")))
     return TRUE;

 return FALSE;
}
