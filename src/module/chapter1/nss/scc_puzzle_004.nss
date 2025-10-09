int StartingConditional()
{
 if(GetIsObjectValid(GetItemPossessedBy(GetPCSpeaker(), "yellowstone001"))
    && GetLocalInt(OBJECT_SELF,"RIGHT") < 1)
     return TRUE;

 return FALSE;
}
