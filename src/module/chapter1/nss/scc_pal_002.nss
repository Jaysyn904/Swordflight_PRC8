//Check if PC is a paladin
//Exclude fallen paladins
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetAlignmentGoodEvil(oPC) != ALIGNMENT_GOOD)
    return FALSE;

 if (GetAlignmentLawChaos(oPC) != ALIGNMENT_LAWFUL)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_PALADIN, oPC) >= 1)
    return TRUE;

 return FALSE;
}
