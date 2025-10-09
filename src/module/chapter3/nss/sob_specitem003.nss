//Creates special extra loot for magic-users.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTag=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

	int nMage = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)				
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC);
 
	int nDruid = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC);
				
	int nBard = GetLevelByClass(CLASS_TYPE_BARD,oPC);
;

 if (nDone==TRUE)
  return;

 if (nMage >= 1)
  CreateItemOnObject("icestaff001");

 else if (nDruid >= 1)
  CreateItemOnObject("stormrod001");

 else if (nBard >= 1)
  CreateItemOnObject(sTag);

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
