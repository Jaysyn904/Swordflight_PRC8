//Check if player is a druid.
int StartingConditional()
{
 if(GetLevelByClass(CLASS_TYPE_DRUID, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
