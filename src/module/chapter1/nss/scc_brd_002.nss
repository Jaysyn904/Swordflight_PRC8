//Check if player is a bard.
int StartingConditional()
{
 if(GetLevelByClass(CLASS_TYPE_BARD, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
