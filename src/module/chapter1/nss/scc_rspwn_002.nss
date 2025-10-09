int StartingConditional()
{
 if(GetLocalInt(GetModule(), "ZARPLOT") >= 2)
        return TRUE;

    return FALSE;
}
