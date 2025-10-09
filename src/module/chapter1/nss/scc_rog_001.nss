//Check if player is a rogue.
//includes random factor.

#include "prc_class_const"

int StartingConditional()
{
 int ndr = d6(1);
 if (ndr > 1)
    return FALSE;

 if(GetLevelByClass(CLASS_TYPE_ROGUE, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_NINJA, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_SCOUT, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_FACTOTUM, GetPCSpeaker()) >= 1)
    return TRUE;
    
 if(GetLevelByClass(CLASS_TYPE_BEGUILER, GetPCSpeaker()) >= 1)
    return TRUE;    

 if(GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
