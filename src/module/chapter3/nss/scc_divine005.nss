//Check to see if PC is NOT a cleric or paladin.
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nClass=GetLevelByClass(CLASS_TYPE_CLERIC,oPC)+GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nAlign=GetAlignmentGoodEvil(oPC);

 if(nClass > 0)
    return FALSE;

 return TRUE;
}
