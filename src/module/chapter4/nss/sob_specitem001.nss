//Create special loot for arcane casters

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nArc=GetLevelByClass(CLASS_TYPE_BARD,oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER)	
			+GetLevelByClass(CLASS_TYPE_WIZARD) 
			+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
			+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC);

 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (nArc > 0)
  {
   CreateItemOnObject(sItem);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
