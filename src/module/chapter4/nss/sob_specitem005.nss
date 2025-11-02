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

	int nDivA = GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC) 
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
				
	int nDivB = GetLevelByClass(CLASS_TYPE_PALADIN,oPC)				
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
 
	int nDivC = GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
				+GetLevelByClass(CLASS_TYPE_UR_PRIEST, oPC)
				+GetLevelByClass(CLASS_TYPE_OCULAR, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTER, oPC)
				+GetLevelByClass(CLASS_TYPE_PRC_EYE_OF_GRUUMSH, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_SHROUDS, oPC)
				+GetLevelByClass(CLASS_TYPE_ORCUS, oPC)
				+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
				+GetLevelByClass(CLASS_TYPE_BLIGHTLORD, oPC);
 
 int nCount=Random(3)+2;

 if (nDone==TRUE)
  return;

 if (nDivA > 1)
  {
   CreateItemOnObject("stormrod001");
   CreateItemOnObject("x2_it_spdvscr402",OBJECT_SELF,nCount);
  }

 else if (nDivB > 1)
  {
   CreateItemOnObject("divstrikewand001");
   CreateItemOnObject("x2_it_spdvscr308",OBJECT_SELF,nCount);
  }

 else if (nDivC > 1)
  {
   CreateItemOnObject("divstrikewand002");
   CreateItemOnObject("nw_it_mpotion003",OBJECT_SELF,nCount);
  }

 else
  {
   CreateItemOnObject("nw_wmgwn009");
   CreateItemOnObject("nw_it_mpotion003",OBJECT_SELF,2);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
