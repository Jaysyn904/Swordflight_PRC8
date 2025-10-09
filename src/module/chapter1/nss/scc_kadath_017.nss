int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(),"doornote001")))
     return TRUE;

 return FALSE;
}
