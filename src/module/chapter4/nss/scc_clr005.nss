//Check if player is NOT a cleric, Blackguard, Paladin
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);

 if(GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1 && nAlign==ALIGNMENT_GOOD)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC) >= 1 && nAlign==ALIGNMENT_EVIL)
    return FALSE;

 return TRUE;
}
