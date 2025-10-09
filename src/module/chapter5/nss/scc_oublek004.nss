#include "prc_class_const"

int StartingConditional()
{	
	object oPC=GetPCSpeaker();
	
	int nArc = GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BARD,oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC);
				
	int nDone=GetLocalInt(GetModule(),"DAERRAGH");

	if (nDone > 0)
		return FALSE;
	
	if(nArc >= 1)
		return TRUE;
	
	/*  if(GetLevelByClass(CLASS_TYPE_BARD,oPC) >= 1)
	return TRUE;

	if(GetLevelByClass(CLASS_TYPE_SORCERER,oPC) >= 1)
	return TRUE;

	if(GetLevelByClass(CLASS_TYPE_WIZARD,oPC) >= 1)
	return TRUE; */

	return FALSE;
	
}