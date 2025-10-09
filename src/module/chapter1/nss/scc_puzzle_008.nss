int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "redstone001"))
    && GetLocalInt(OBJECT_SELF,"LEFT") < 1)
     return TRUE;

 return FALSE;
}
