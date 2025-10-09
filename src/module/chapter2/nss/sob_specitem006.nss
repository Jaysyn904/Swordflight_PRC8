//Creates feat-specific magical armor in a placeable's inventory.
//Place in OnDeath and OnOpen slots.
#include "prc_class_const"
#include "NW_O2_CONINCLUDE"

void main()
{
	object oPC=GetLastOpener();
	
	int nLight;
	int nAsc=GetAssociateType(oPC);
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

	if (nAsc != ASSOCIATE_TYPE_NONE)
	{
		oPC=GetMaster(oPC);
	}
 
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

 if (nDone==FALSE)
  {
   if (nLight >= 1)
    {
     CreateItemOnObject("nw_maarcl071"); //Leather Armor +2
    }

   else if (GetHasFeat(FEAT_ARMOR_PROFICIENCY_HEAVY,oPC))
    {
     CreateItemOnObject("nw_maarcl068"); //Full Plate +2
    }

   else
    {
     CreateItemOnObject("nw_maarcl066"); //Chain Mail +2
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
