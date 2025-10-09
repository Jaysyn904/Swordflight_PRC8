int StartingConditional()
{
    int nGold = GetGold(GetPCSpeaker());
    if (nGold < 25)
        return FALSE;

    return TRUE;
}
