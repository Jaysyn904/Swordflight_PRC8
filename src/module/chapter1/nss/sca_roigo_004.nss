#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	
	int nClass = GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC);

	
	object oItem = GetItemPossessedBy(oPC,"necbook001");

	SetLocalInt(OBJECT_SELF,"ONCEDONE2",TRUE);

	if(!GetIsObjectValid(oItem))
	{
		ActionSpeakString("Where is this book you speak of? What game are you playing?");
		AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
	}

	else if (nClass < 1)
	{
		DestroyObject(oItem);
		GiveXPToCreature(oPC,10);
		GiveGoldToCreature(oPC,500);
	}

	else
	{
		GiveXPToCreature(oPC,10);
		//SetIdentified(oItem,TRUE);
	}

}