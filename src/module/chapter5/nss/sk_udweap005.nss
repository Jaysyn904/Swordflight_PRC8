#include "prc_class_const"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 object oShield;
 int nRndA=Random(3)+1;
 int nRndB=Random(5)+1;
 int nRndC=Random(2)+1;
 int nRndD=Random(17)+1;
 int nRndE=Random(4)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d3());
 object oLoot;
 string sRod;
 int nArc=GetLevelByClass(CLASS_TYPE_BARD)
		+GetLevelByClass(CLASS_TYPE_SORCERER)
		+GetLevelByClass(CLASS_TYPE_WIZARD) 
		+GetLevelByClass(CLASS_TYPE_BEGUILER)
		+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER)
		+GetLevelByClass(CLASS_TYPE_DUSKBLADE)
		+GetLevelByClass(CLASS_TYPE_HEXBLADE)
		+GetLevelByClass(CLASS_TYPE_WARMAGE)
		+GetLevelByClass(CLASS_TYPE_SHADOWCASTER)
		+GetLevelByClass(CLASS_TYPE_WARLOCK)
		+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT);

 string sWLoot;
 string sRLootA;
 string sRLootB;

 if (nArc > 0)
  sRod="thunderrod001";

 else
  sRod="stormrod001";

 if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID))
  sWLoot="nw_wsmmsc010"; //Scimitar +2

 else
  sWLoot="nw_wblmms010"; //Morningstar +2

 switch (nRndE)
  {
   case 1:
   sRLootA="nw_it_msmlmisc19"; //Fairy Dust
   sRLootB="nw_it_msmlmisc12"; //Fenberry
   break;

   case 2:
   sRLootA="nw_it_msmlmisc07"; //Ettercap Gland
   sRLootB="nw_it_msmlmisc25"; //Ichor
   break;

   case 3:
   sRLootA="nw_it_msmlmisc08"; //Fire Beetle Belly
   sRLootB="basiliskeye001"; //Basilisk Eye
   break;

   case 4:
   sRLootA="nw_it_msmlmisc14"; //Gargoyle Skull
   sRLootB="quartzblue001"; //Blue Quartz
   break;
  }

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch(nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wswdg001",OBJECT_SELF); //Dagger
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wblcl001",OBJECT_SELF); //Club
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_wspsc001",OBJECT_SELF); //Sickle
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nMod),oWeapon);

   switch (nRndB)
    {
     case 1:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
     break;

     case 2:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
     break;

     case 3:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
     break;

     case 4:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
     break;

     case 5:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d8),oWeapon);
     break;
    }

   switch (nRndD)
    {
     case 1:
     oLoot=CreateItemOnObject("curesevpot001",OBJECT_SELF,nRndC);
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 2:
     oLoot=CreateItemOnObject("nw_it_medkit003",OBJECT_SELF,nRndC);
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 3:
     oLoot=CreateItemOnObject("nw_it_sparscr805",OBJECT_SELF,nRndC); //Summon Creature VIII
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 4:
     oLoot=CreateItemOnObject("x1_it_spdvscr802"); //Sunburst
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 5:
     oLoot=CreateItemOnObject("x1_it_spdvscr704",OBJECT_SELF,nRndC); //Firestorm
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 6:
     oLoot=CreateItemOnObject("x2_it_sparscr401",OBJECT_SELF,nRndC+1); //Ice Storm
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 7:
     oLoot=CreateItemOnObject("nw_it_MNECK008"); //Periapt of Wisdom +2
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 8:
     oLoot=CreateItemOnObject("commandring002");
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 9:
     oLoot=CreateItemOnObject(sRod);
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 10:
     oLoot=CreateItemOnObject("nw_it_sparscr904"); //Summon Creature IX
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 11:
     oLoot=CreateItemOnObject("x2_it_spdvscr605"); //Heal
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 12:
     oLoot=CreateItemOnObject("nw_it_medkit004",OBJECT_SELF,nRndC);
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 13:
     oLoot=CreateItemOnObject("nw_maarcl092"); //Nymph Cloak +2
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 14:
     oLoot=CreateItemOnObject("x2_it_spdvscr308",OBJECT_SELF,nRndC+1); //Cure Serious Wounds
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 15:
     oLoot=CreateItemOnObject(sWLoot);
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 16:
     oLoot=CreateItemOnObject("nw_it_mring014"); //Ring of Clear Thought +2
     SetDroppableFlag(oLoot,TRUE);
     break;

     case 17:
     object oLootA=CreateItemOnObject("x2_it_cfm_wand"); //Bone Wand
     object oLootB=CreateItemOnObject("x2_it_cfm_pbottl"); //Potion Bottle
     object oLootC=CreateItemOnObject("x2_it_cfm_bscrl"); //Blank Scroll
     object oLootD=CreateItemOnObject("x1_wmgrenade007",OBJECT_SELF,nRndC+1); //Thunderstone
     object oLootE=CreateItemOnObject(sRLootA); //Random Reagent
     object oLootF=CreateItemOnObject("x1_wmgrenade006",OBJECT_SELF,nRndC); //Tanglefoot
     object oLootG=CreateItemOnObject("x1_wmgrenade004",OBJECT_SELF,nRndC); //Choking Powder
     object oLootH=CreateItemOnObject(sRLootB); //Random Reagent
     SetDroppableFlag(oLootA,TRUE);
     SetDroppableFlag(oLootB,TRUE);
     SetDroppableFlag(oLootC,TRUE);
     SetDroppableFlag(oLootD,TRUE);
     SetDroppableFlag(oLootE,TRUE);
     SetDroppableFlag(oLootF,TRUE);
     SetDroppableFlag(oLootG,TRUE);
     SetDroppableFlag(oLootH,TRUE);
     break;
    }
  }
}
