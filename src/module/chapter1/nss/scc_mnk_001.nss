//Check if player is a monk.
//also includes random factor.

#include "prc_class_const"

int StartingConditional()
{
 int ndr = d6(1);
 if (ndr > 1)
  return FALSE;


 if(GetLevelByClass(CLASS_TYPE_MONK, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_SOHEI, GetPCSpeaker()) >= 1)
    return TRUE;

 if(GetLevelByClass(CLASS_TYPE_SWORDSAGE, GetPCSpeaker()) >= 1)
    return TRUE;

 return FALSE;
}
