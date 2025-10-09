const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oWeapon;
 int nRndA=Random(3)+1;
 int nRndB=Random(5)+1;
 int nRndC=Random(10)+1;
 int nRndD=Random(23)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d3());
 object oPouch;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
  {
   switch(nRndA)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wswss001",OBJECT_SELF); //Shortsword
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wblhl001",OBJECT_SELF); //Light hammer
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_waxhn001",OBJECT_SELF); //Handaxe
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nMod),oWeapon);

   switch (nRndB)
    {
     case 1:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ACID,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 2:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 3:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 4:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;

     case 5:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d6),oWeapon);
     break;
    }

   /*if (nRndC < 4)
    {
     SetLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_knockdown001");
    }

   else if (nRndC < 7)
    {
     SetLocalString(OBJECT_SELF,"X2_SPECIAL_COMBAT_AI_SCRIPT","sai_disarm001");
    }

   else
    {
     CreateItemOnObject("tboldaxe004",OBJECT_SELF,50); //Thunderbolt Axe +4
    }*/
  if (nRndC > 7)
   {
    switch (nRndD)
    {
     case 1:
     oPouch=CreateItemOnObject("goldpouch001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 2:
     oPouch=CreateItemOnObject("goldpouch002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 3:
     oPouch=CreateItemOnObject("potionpack001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject("nw_it_medkit001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject("nw_it_medkit002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject("nw_wswdg001"); //Dagger
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject("nw_wswmdg002"); //Dagger +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 8:
     oPouch=CreateItemOnObject("nw_wswmdg008"); //Dagger +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 9:
     oPouch=CreateItemOnObject("goldpouch003");
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 10:
     oPouch=CreateItemOnObject("nw_wblmml002"); //Mace +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 11:
     oPouch=CreateItemOnObject("nw_waxhn001"); //Handaxe
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 12:
     oPouch=CreateItemOnObject("nw_wblml001"); //Mace
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 13:
     oPouch=CreateItemOnObject("nw_it_mneck001"); //Amulet of Nat Armor +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 14:
     oPouch=CreateItemOnObject("nw_wswss001"); //Short Sword
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 15:
     oPouch=CreateItemOnObject("nw_it_mbracer002"); //Bracers +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 16:
     oPouch=CreateItemOnObject("nw_wblhl001"); //Light Hammer
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 17:
     oPouch=CreateItemOnObject("nw_waxmhn002"); //Handaxe +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 18:
     oPouch=CreateItemOnObject("nw_wblmhl002"); //Light Hammer +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 19:
     oPouch=CreateItemOnObject("nw_wswmss002"); //Short Sword +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 20:
     oPouch=CreateItemOnObject("alcliq001"); //Spirits Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 21:
     oPouch=CreateItemOnObject("alcale001"); //Ale Bottle
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 22:
     oPouch=CreateItemOnObject("nw_it_mboots001"); //Boots of Striding +1
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 23:
     oPouch=CreateItemOnObject("nw_it_mbracer012"); //Lesser Gauntlets of Ogre Power
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
   }
  }
}
