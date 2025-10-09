#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nClass = GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC) 
				+GetLevelByClass(CLASS_TYPE_DRUID,oPC) 
				+GetLevelByClass(CLASS_TYPE_RANGER,oPC)				
				+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST,oPC);
	
	int nDone = GetLocalInt(GetModule(),"WWOLFHUNT");


	if (nDone > 0)
		return FALSE;

	if (nClass > 0)
		return TRUE;

	return FALSE;
}
