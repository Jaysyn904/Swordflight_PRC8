//Check to see if PC is not good-aligned.
int StartingConditional()
{
 if(GetAlignmentGoodEvil(GetPCSpeaker()) == ALIGNMENT_GOOD)
    return FALSE;

    return TRUE;
}
