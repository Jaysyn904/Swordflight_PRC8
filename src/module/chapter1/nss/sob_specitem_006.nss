//Gives Wand of Missiles to Arcane Spellcaster, Wand of Lesser Summoning to others.
#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC=GetLastOpener();
	object oItem;
	
	int nAsc = GetAssociateType(oPC);	
	int nDone = GetLocalInt(OBJECT_SELF,"ONCEDONE");
	int nArc = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)				
				+GetLevelByClass(CLASS_TYPE_SHADOW_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NOCTUMANCER, oPC);	

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC = GetMaster(oPC);
	}

	if (nDone==FALSE)
	{
		if (nArc >= 1)
		{
			oItem=CreateItemOnObject("nw_wmgwn004",OBJECT_SELF); //Wand of Missiles
			SetIdentified(oItem,FALSE);
		}

		else
		{
			oItem=CreateItemOnObject("nw_wmgwn013",OBJECT_SELF); //Wand of Lesser Summoning
			SetIdentified(oItem,FALSE);
		}

		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}

}