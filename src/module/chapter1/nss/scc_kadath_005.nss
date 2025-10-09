int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "plotbag001")))
     return TRUE;

 return FALSE;
}
