int StartingConditional()
{
    int nGold = GetGold(GetPCSpeaker());
    if (nGold < 5)
        return FALSE;

    return TRUE;
}
