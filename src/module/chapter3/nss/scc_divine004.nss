//Check to see if PC is non-evil cleric or paladin.
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nClass=GetLevelByClass(CLASS_TYPE_CLERIC,oPC)+GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nAlign==ALIGNMENT_EVIL)
    return FALSE;

 if(nClass > 0)
    return TRUE;

 return FALSE;
}
