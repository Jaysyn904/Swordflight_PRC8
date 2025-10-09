//Rewards PC's successful search check with a random item of small value
//and a small XP reward.
//NW_WMGWN002

#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
 
	int nXP=32+d8();
	int nAlign=GetAlignmentGoodEvil(oPC);
	int nClass;
	
	nClass = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
			+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC);

	if (nClass >= 1)
	{
		CreateItemOnObject("nw_wmgwn009",oPC,1); //Wand of the Heavens
	}

	else
	CreateItemOnObject("nw_wmgwn002",oPC,1); //Wand of Fireball

	GiveXPToCreature(oPC,nXP);
}