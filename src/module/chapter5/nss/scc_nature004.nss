 //Check if PC is a druid or Barbarian.
 
#include "prc_class_const"
 
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)+GetLevelByClass(CLASS_TYPE_DRUID,oPC) >= 1)
  return TRUE;

 return FALSE;
}

