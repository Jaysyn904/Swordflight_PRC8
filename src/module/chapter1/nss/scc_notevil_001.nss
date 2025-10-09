//Check to see if PC is not evil.
int StartingConditional()
{
 if(GetAlignmentGoodEvil(GetPCSpeaker()) == ALIGNMENT_EVIL)
    return FALSE;

    return TRUE;
}
