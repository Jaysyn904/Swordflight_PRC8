#include "prc_class_const"
#include "prc_feat_const"

void main()
{
 object oPC = GetPCSpeaker();
 
 int nRnd = d4();
 int nClass;
 
	nClass = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
			+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
			+GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
			+GetLevelByClass(CLASS_TYPE_HATHRAN,oPC)				
			+GetLevelByClass(CLASS_TYPE_VERDANT_LORD,oPC)
			+GetLevelByClass(CLASS_TYPE_JUSTICEWW,oPC)
			+GetLevelByClass(CLASS_TYPE_LION_OF_TALISID,oPC)
			+GetLevelByClass(CLASS_TYPE_FORESTMASTER,oPC)
			+GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);

	GiveXPToCreature(oPC, 14 + d8());
	
	CreateItemOnObject("nw_it_msmlmisc12",oPC);

	if (nClass >=1 || GetHasFeat(FEAT_PLANT_DOMAIN_POWER,oPC))
	{
		CreateItemOnObject("nw_it_msmlmisc12",oPC);
	}

	if (nRnd==4)
	{
		CreateItemOnObject("nw_it_msmlmisc12",oPC);
	}

	SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
