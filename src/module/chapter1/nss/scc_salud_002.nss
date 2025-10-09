int StartingConditional()
{
    int iGold = GetGold(GetPCSpeaker());
    if (iGold < 8)
        return TRUE;

    return FALSE;
}
