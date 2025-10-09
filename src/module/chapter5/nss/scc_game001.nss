int StartingConditional()
{
    int iGold = GetGold(GetPCSpeaker());
    if (iGold >= GetHitDice(GetPCSpeaker())*100)
        return TRUE;

    return FALSE;
}
