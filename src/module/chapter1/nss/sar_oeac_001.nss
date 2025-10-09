#include "prc_class_const"

void main()
{
	object oEnter = GetEnteringObject();
	int nLevel = GetHitDice(oEnter);
	int nReward = 100/nLevel;
	int nArcane = GetLevelByClass(CLASS_TYPE_BARD, oEnter)
					+GetLevelByClass(CLASS_TYPE_SORCERER, oEnter)
					+GetLevelByClass(CLASS_TYPE_WIZARD, oEnter)							 
					+GetLevelByClass(CLASS_TYPE_BEGUILER, oEnter)
					+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oEnter)
					+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oEnter)
					+GetLevelByClass(CLASS_TYPE_HEXBLADE, oEnter)
					+GetLevelByClass(CLASS_TYPE_WARLOCK, oEnter)
					+GetLevelByClass(CLASS_TYPE_WARMAGE, oEnter);

	object oChest=GetObjectByTag("quixchest001");
	object oItem;

	if (GetIsPC(oEnter) && !GetIsPossessedFamiliar(oEnter) && GetLocalInt(GetModule(),"CAVEENTRANCE")==FALSE)
	{
		FloatingTextStringOnCreature("You have found a lair of Asabi raiders.",oEnter);
		GiveXPToCreature(oEnter,nReward);

		if (nArcane >= 1)
		{
			oItem=CreateItemOnObject("nw_wmgwn002",oChest); //Wand of Fire
			SetItemCharges(oItem,25);
		}

		SetLocalInt(GetModule(),"CAVEENTRANCE",TRUE);
	}
}