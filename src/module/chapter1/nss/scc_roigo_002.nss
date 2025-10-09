int StartingConditional()
{
 if (GetLocalInt(OBJECT_SELF,"ONCEDONE2")==TRUE)
     return FALSE;

 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "necbook001")))
     return TRUE;

 return FALSE;
}
