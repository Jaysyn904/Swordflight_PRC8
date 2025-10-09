//Check if PC belongs to the same religion, includes random factor.
int StartingConditional()
{
    int ndr = d6(1);
    if (ndr > 1)
        return FALSE;

    if (GetDeity(OBJECT_SELF)==GetDeity(GetPCSpeaker()))
        return TRUE;

    return FALSE;
}
