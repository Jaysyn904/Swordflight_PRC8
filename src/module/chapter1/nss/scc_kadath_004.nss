int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "plotbag001")))
     return FALSE;

 return TRUE;
}
