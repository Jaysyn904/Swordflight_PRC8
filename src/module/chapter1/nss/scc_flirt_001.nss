#include "prc_inc_racial"	

int StartingConditional()
{
    int idr = d6(1);
    if (idr > 1)
        return FALSE;

    if(GetAbilityScore(GetPCSpeaker(), ABILITY_CHARISMA) < 10)
        return FALSE;
    if(GetGender(GetPCSpeaker()) != GENDER_FEMALE)
        return FALSE;
    if(GetGender(OBJECT_SELF) == GENDER_FEMALE)
        return FALSE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HUMAN)
        return TRUE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HALFELF)
        return TRUE;
    if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_ELF)
        return TRUE;

    return FALSE;
}
