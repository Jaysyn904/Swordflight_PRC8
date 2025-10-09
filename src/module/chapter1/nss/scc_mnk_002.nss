//Check if character is a monk.

#include "prc_class_const"

int StartingConditional()
{
 if(GetLevelByClass(CLASS_TYPE_MONK, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_SOHEI, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_SWORDSAGE, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
