//Creates special extra loot for magic-users.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC = GetLastOpener();
	
	int nAsc = GetAssociateType(oPC);
	int nDone = GetLocalInt(OBJECT_SELF,"ONCEDONE");
	int nUmd = GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
	int nClass;
		
	nClass = GetLevelByClass(CLASS_TYPE_BARD, oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
			+GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC);
	
	string sTag = GetLocalString(OBJECT_SELF,"MYITEM");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC = GetMaster(oPC);
	}

	if (nDone==TRUE)
		return;

	if (nClass >= 1 || nUmd >= 10)
	{
		CreateItemOnObject(sTag);
		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}