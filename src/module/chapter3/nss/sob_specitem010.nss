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

 if (nDone==TRUE)
  return;

	int nClass  = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
					+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
					+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
					+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
					+GetLevelByClass(CLASS_TYPE_HEALER, oPC) 
					+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
					+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
				

 if (nClass > 0)
  CreateItemOnObject("holysymbol004");

 else
  CreateItemOnObject("toughamulet004");

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
