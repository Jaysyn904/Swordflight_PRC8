//Creates special loot customized for rangers, druids and barbarians.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 string sBrbItem="brbicarmor005";
 string sDrdItem;
 string sRngItem;
 int nRndB=Random(3)+1;

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 int nBrb=GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC);
 
 int nDrd=GetLevelByClass(CLASS_TYPE_DRUID,oPC);
 
 int nRng=GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 
 int nArmorless = GetLevelByClass(CLASS_TYPE_MONK,oPC)
					+GetLevelByClass(CLASS_TYPE_BARD,oPC)
					+GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
					+GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
					+GetLevelByClass(CLASS_TYPE_ARCHIVIST,oPC)
					+GetLevelByClass(CLASS_TYPE_PSION,oPC)
					+GetLevelByClass(CLASS_TYPE_HEALER,oPC)
					+GetLevelByClass(CLASS_TYPE_NINJA,oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC);					  
					  
 string sArmor=GetTag(GetItemInSlot(INVENTORY_SLOT_CHEST,oPC));

 if (nDone==TRUE)
  return;

 if (nArmorless > 0 || GetStringLeft(sArmor,7)=="drdrobe")
  {
   sDrdItem="drdrobe005";
   sRngItem="drdrobe005";
  }

 else
  {
   sDrdItem="drdarmor003";
   sRngItem="rngarmor005";
  }

 if (nDrd >= 1)
  {
   CreateItemOnObject(sDrdItem);
   CreateItemOnObject("holysymbol005");
  }

 else if (nRng >= 1)
  {
   CreateItemOnObject(sRngItem);
   CreateItemOnObject("holysymbol005");
  }

 else if (nBrb >= 1)
  {
   CreateItemOnObject(sBrbItem);
  }

 if (nBrb >=1)
  {
   CreateItemOnObject("fogbelt001");
   CreateItemOnObject("bbnnecklace005");
  }

 else
  {
   CreateItemOnObject("nw_it_mbelt008");
  }

 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
