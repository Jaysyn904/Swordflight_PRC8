int StartingConditional()
{
 if(GetLocalInt(GetModule(), "ZARPLOT") < 1)
        return TRUE;

    return FALSE;
}
