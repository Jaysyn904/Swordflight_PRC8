const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

#include "prc_class_const"

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 object oShield;
 int nRndA=Random(3)+1;
 int nRndB=Random(5)+1;
 int nRndC=Random(2)+1;
 int nRndD=Random(17)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d3());
 object oLoot;
 string sRod;
 int nDiv=GetLevelByClass(CLASS_TYPE_CLERIC)
		 +GetLevelByClass(CLASS_TYPE_DRUID)
		 +GetLevelByClass(CLASS_TYPE_ARCHIVIST)
		 +GetLevelByClass(CLASS_TYPE_HEALER)
		 +GetLevelByClass(CLASS_TYPE_SHAMAN);
		 
 string sWLoot="nw_wswmls010"; //Longsword +2

 if (nDiv > 0)
  sRod="stormrod001";

 else
  sRod="thunderrod001";

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch (nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wswls001",OBJECT_SELF); //Longsword
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wswrp001",OBJECT_SELF); //Rapier
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_wdbqs001",OBJECT_SELF); //Quarterstaff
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
     object oLootE=CreateItemOnObject("nw_it_msmlmisc19"); //Fairy Dust
     object oLootF=CreateItemOnObject("x1_wmgrenade006",OBJECT_SELF,nRndC); //Tanglefoot
     object oLootG=CreateItemOnObject("x1_wmgrenade004",OBJECT_SELF,nRndC); //Choking Powder
     SetDroppableFlag(oLootA,TRUE);
     SetDroppableFlag(oLootB,TRUE);
     SetDroppableFlag(oLootC,TRUE);
     SetDroppableFlag(oLootD,TRUE);
     SetDroppableFlag(oLootE,TRUE);
     SetDroppableFlag(oLootF,TRUE);
     SetDroppableFlag(oLootG,TRUE);
     break;
    }
  }
}
