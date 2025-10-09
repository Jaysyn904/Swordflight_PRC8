int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "kadartifact005")))
     return TRUE;

 return FALSE;
}
