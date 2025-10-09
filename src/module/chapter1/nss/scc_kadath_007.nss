int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact002")))
     return TRUE;

 return FALSE;
}
