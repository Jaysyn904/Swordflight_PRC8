#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nDone = GetLocalInt(GetModule(),"LAGURON");
	
	int nClass = GetLevelByClass(CLASS_TYPE_MONK,oPC)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI,oPC);

	if (nDone > 0)
	return FALSE;

	if (nClass > 8)
		return TRUE;

	return FALSE;
}