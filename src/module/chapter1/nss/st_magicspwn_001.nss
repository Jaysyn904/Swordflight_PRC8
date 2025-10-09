#include "prc_class_const"

void main()
{
	object oPC = GetEnteringObject();
	
	int nMage = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)	
				+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NOCTUMANCER, oPC);				
			
	int nDone=GetLocalInt(GetArea(OBJECT_SELF),"MAGICSPAWN");
	location lSpawn=GetLocation(GetObjectByTag("magicspawn001"));

	if (GetIsPC(oPC) && nDone==FALSE && nMage >= 1)
	{
		CreateObject(OBJECT_TYPE_PLACEABLE,"magiclock001",lSpawn);
		FloatingTextStringOnCreature ("Your familiarity with the arcane enables you to perceive a chest, magically concealed in the shadows.",oPC);
		SetLocalInt(GetArea(OBJECT_SELF),"MAGICSPAWN",TRUE);
	}
}