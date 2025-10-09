#include "prc_class_const"

void main()
{
	object oPC = GetPCSpeaker();
	object oBush = GetObjectByTag("pl_bushworg001");
	object oWP = GetObjectByTag("wp_bushworg001");
	
	int nDone = GetLocalInt(GetModule(),"WORGQUEST");
	
	int nLevel = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
				+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
				+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
				+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
				+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
				
	int nXP = 150+nLevel+d10();

	if (nDone==FALSE)
	{
		SetUseableFlag(oBush,TRUE);
		SetMapPinEnabled(oWP,1);
		SendMessageToPC(oPC,"You have found the location to a hidden goblin cache.");
		GiveXPToCreature(oPC,nXP);
		SetLocalInt(GetModule(),"WORGQUEST",TRUE);
	}

}