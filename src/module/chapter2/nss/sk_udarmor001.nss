#include "prc_class_const"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
	object oPC=GetFirstPC();
	object oItem;
	
	int nUser = GetUserDefinedEventNumber();
	int nRnd=d2();
	int nLight;

	nLight = GetLevelByClass(CLASS_TYPE_ROGUE, oPC)
			+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
			+GetLevelByClass(CLASS_TYPE_MONK, oPC)
			+GetLevelByClass(CLASS_TYPE_BARD, oPC)
            +GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
			+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
			+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
			+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
			+GetLevelByClass(CLASS_TYPE_BINDER, oPC)
			+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
			+GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC)
			+GetLevelByClass(CLASS_TYPE_NINJA, oPC)
			+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, oPC)
			+GetLevelByClass(CLASS_TYPE_SCOUT, oPC)
			+GetLevelByClass(CLASS_TYPE_PSION, oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)
			+GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC)
			+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC)
			+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
			+GetLevelByClass(CLASS_TYPE_TRUENAMER, oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_WILDER, oPC)
			+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);


 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   if (nLight >= 1)
    {
     oItem=CreateItemOnObject("nw_aarcl001",OBJECT_SELF); //Leather Armor
     ActionEquipItem(oItem,INVENTORY_SLOT_CHEST);
    }

   else if (GetHasFeat(FEAT_ARMOR_PROFICIENCY_HEAVY,oPC))
    {
     if (nRnd==2)
      {
       oItem=CreateItemOnObject("nw_aarcl005",OBJECT_SELF); //Splint Mail
       ActionEquipItem(oItem,INVENTORY_SLOT_CHEST);
      }

     else
      {
       oItem=CreateItemOnObject("nw_aarcl011",OBJECT_SELF); //Banded Mail
       ActionEquipItem(oItem,INVENTORY_SLOT_CHEST);
      }
    }

   else
    {
     if (nRnd==2)
      {
       oItem=CreateItemOnObject("nw_aarcl004",OBJECT_SELF); //Chain Mail
       ActionEquipItem(oItem,INVENTORY_SLOT_CHEST);
      }

     else
      {
       oItem=CreateItemOnObject("nw_aarcl010",OBJECT_SELF); //Breastplate
       ActionEquipItem(oItem,INVENTORY_SLOT_CHEST);
      }
    }
   }
}
