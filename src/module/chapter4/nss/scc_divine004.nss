//Check to see if PC is non-evil cleric or paladin.

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 
 int nClass = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC) 
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
				
 int nAlign=GetAlignmentGoodEvil(oPC);

 if (nAlign==ALIGNMENT_EVIL)
    return FALSE;

 if(nClass > 0)
    return TRUE;

 return FALSE;
}
