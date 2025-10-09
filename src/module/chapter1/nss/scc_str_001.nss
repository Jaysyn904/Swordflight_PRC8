int StartingConditional()
{
   int idr = d2(1);
   if (idr > 1)
        return FALSE;

    if(GetAbilityScore(GetPCSpeaker(), ABILITY_STRENGTH) < 16)
        return FALSE;

    return TRUE;
}
