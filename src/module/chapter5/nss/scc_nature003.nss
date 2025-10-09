 //Check if PC is a Ranger or Barbarian.
 
#include "prc_class_const"
  
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)+GetLevelByClass(CLASS_TYPE_RANGER,oPC)+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC)>= 1)
  return TRUE;

 return FALSE;
}

