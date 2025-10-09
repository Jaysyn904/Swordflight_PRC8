//Check to see if PC is not chaotic.
int StartingConditional()
{
 if(GetAlignmentLawChaos(GetPCSpeaker()) == ALIGNMENT_CHAOTIC)
    return FALSE;

    return TRUE;
}
