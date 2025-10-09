//Creates armor, of a type tailored to PC's feats and abilities.

#include "NW_O2_CONINCLUDE"
#include "prc_class_const"

void main()
{
	object oPC = GetLastOpener();
	object oItem;
	
	int nAsc = GetAssociateType(oPC);
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
	
	int nBard=GetLevelByClass(CLASS_TYPE_BARD,oPC);
 
	int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oPC)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, oPC)
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
				+GetLevelByClass(CLASS_TYPE_SACREDFIST, oPC)
				+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
				+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, oPC)
				+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, oPC)
				+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, oPC);
 
	int nSorc = GetLevelByClass(CLASS_TYPE_SORCERER,oPC);
 
	int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC);
 
	int nLight = GetLevelByClass(CLASS_TYPE_ROGUE, oPC)
				+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_BINDER, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC)
				+GetLevelByClass(CLASS_TYPE_NINJA, oPC)
				+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, oPC)
				+GetLevelByClass(CLASS_TYPE_SCOUT, oPC)
				+GetLevelByClass(CLASS_TYPE_PSION, oPC)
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

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==FALSE)
  {
   if (nBard >= 1)
    {
     oItem=CreateItemOnObject("jestersuit001",OBJECT_SELF); //Jester's Outfit +1
     SetIdentified(oItem,FALSE);
    }

   else if (nSorc+nWiz >= 1)
    {
     oItem=CreateItemOnObject("knaverobe001",OBJECT_SELF); //Knave's Robe
    }

   else if (nMonk >= 1)
    {
     oItem=CreateItemOnObject("nw_mcloth018",OBJECT_SELF); //Robe of the Shining Hand +1
     SetIdentified(oItem,FALSE);
    }

   else if (nLight >= 1)
    {
     oItem=CreateItemOnObject("nw_maarcl044",OBJECT_SELF); //Leather Armor +1
     //oItemB=CreateItemOnObject("nw_maarcl049",OBJECT_SELF); //Breastplate +1
     SetIdentified(oItem,FALSE);
    //SetIdentified(oItemB,FALSE);
    }

   else if (GetHasFeat(FEAT_ARMOR_PROFICIENCY_MEDIUM,oPC)
            && !GetHasFeat(FEAT_ARMOR_PROFICIENCY_HEAVY,oPC))
    {
     oItem=CreateItemOnObject("nw_maarcl035",OBJECT_SELF); //Chain Mail +1
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_aarcl007",OBJECT_SELF); //Full Plate
    }
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
