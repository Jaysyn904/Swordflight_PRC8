//Check if PC is an arcane spellcaster, bards excluded.
//Also includes random factor.

#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	int nRnd = d4();
	
	int nClass = GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC);
				
	if (nRnd > 1)
		return FALSE;

	if (nClass>= 1)
		return TRUE;

	return FALSE;
}