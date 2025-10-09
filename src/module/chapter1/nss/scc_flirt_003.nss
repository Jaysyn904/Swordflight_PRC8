int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(GetAbilityScore(GetPCSpeaker(), ABILITY_CHARISMA) < 12)
        return FALSE;
    if(GetGender(GetPCSpeaker()) != GENDER_FEMALE)
        return FALSE;
    if(GetGender(OBJECT_SELF) == GENDER_FEMALE)
        return FALSE;

    return TRUE;
}
