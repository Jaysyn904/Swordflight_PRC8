//Creates class-specific magical item in a placeable's inventory.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC=GetLastOpener();
	int nAsc=GetAssociateType(oPC);
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
	object oItemA;
	object oItemB;

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC = GetMaster(oPC);
	}

	int nBrd = GetLevelByClass(CLASS_TYPE_BARD, oPC);
	
	int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
	
	int nSor = GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC); 

	if (nDone==FALSE)
	{
		if (nWiz+nSor > nBrd)
		{
			oItemA=CreateItemOnObject("sweeper001");
			SetItemCharges(oItemA,39);
		}

		else if (nBrd >= 1)
		{
			oItemA=CreateItemOnObject("blasthorn001");
			SetItemCharges(oItemA,19);
			oItemB=CreateItemOnObject("doveharp001");
			SetItemCharges(oItemB,20);
		}

		else
		{
			oItemA=CreateItemOnObject("nw_wmgwn004");
			SetItemCharges(oItemA,25);
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}