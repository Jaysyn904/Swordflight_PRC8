//check if PC is a Shifter

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_SHIFTER,oPC)
	+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER,oPC) >= 1)
  return TRUE;

 return FALSE;
}
