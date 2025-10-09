//Check if player is a neutral cleric.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetAlignmentGoodEvil(oPC) != ALIGNMENT_NEUTRAL)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
    return TRUE;

 /*if(GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC) >= 1)
    return TRUE;*/

 return FALSE;
}
