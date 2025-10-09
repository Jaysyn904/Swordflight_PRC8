//Creates special extra loot for magic-users.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

	int nArc = GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
		  
		  
	int nDiv = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC) 
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD, oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS, oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS, oPC)
				+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTLORD, oPC);

 if (nDone==TRUE)
  return;

 if (nArc > 5)
  CreateItemOnObject("thunderrod001");

 else if (nDiv > 5)
  CreateItemOnObject("stormrod001");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
