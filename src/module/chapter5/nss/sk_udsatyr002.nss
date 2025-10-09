
//User-Defined Event for Ooze

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;
void main()
{
 int nUser = GetUserDefinedEventNumber();
 int nRndA=Random(10)+1;
 int nRndB=Random(7)+1;
 int nRndC=Random(4)+1;
 int nRndD=d3()+2;
 int nRndE=Random(12)+1;
 int nLevel=GetHitDice(OBJECT_SELF);
 int nMod=((nLevel/10)+d3());
 string sWine="alcwine00"+IntToString(nRndB);
 string sAle="alcale00"+IntToString(nRndC);
 string sLiq="alcliq00"+IntToString(nRndD);
 object oWeapon;
 object oPouch;

 if (nUser == EVENT_USER_DEFINED_POSTSPAWN)
 {
  switch(nRndC)
    {
     case 1:
     oWeapon=CreateItemOnObject("nw_wplhb001",OBJECT_SELF); //Halberd
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 2:
     oWeapon=CreateItemOnObject("nw_wswgs001",OBJECT_SELF); //Greatsword
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 3:
     oWeapon=CreateItemOnObject("nw_wblfh001",OBJECT_SELF); //Heavy Flail
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;

     case 4:
     oWeapon=CreateItemOnObject("nw_wplss001",OBJECT_SELF); //Spear
     ActionEquipItem(oWeapon,INVENTORY_SLOT_RIGHTHAND);
     SetDroppableFlag(oWeapon,FALSE);
     break;
    }

   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(nMod),oWeapon);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,nMod),oWeapon);
   //AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(nMod),oWeapon);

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

     case 6:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_FIRE,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_COLD,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;

     case 7:
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_ELECTRICAL,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d4),oWeapon);
     break;
    }

  if (nRndA > 3)
   {
    object oWine=CreateItemOnObject(sWine);
    SetDroppableFlag(oWine,TRUE);
    object oDust=CreateItemOnObject("nw_it_msmlmisc19");
    SetDroppableFlag(oDust,TRUE);
   }

  if (nRndA > 4)
   {
    object oAle=CreateItemOnObject(sAle);
    object oLiq=CreateItemOnObject(sLiq);
    SetDroppableFlag(oAle,TRUE);
    SetDroppableFlag(oLiq,TRUE);
   }

  if (nRndA > 6)
   {
    switch (nRndE)
    {
     case 1:
     oPouch=CreateItemOnObject("goldpouch002");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 2:
     oPouch=CreateItemOnObject("potionpack001");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 3:
     oPouch=CreateItemOnObject("nw_it_medkit003",OBJECT_SELF,nRndD);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 4:
     oPouch=CreateItemOnObject("nw_wblmcl010"); //Club +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 5:
     oPouch=CreateItemOnObject("goldpouch003");
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 6:
     oPouch=CreateItemOnObject("nw_wspmsc010"); //Sickle +2
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 7:
     oPouch=CreateItemOnObject("nw_it_mneck012"); //Amulet of Nat Armor +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 8:
     oPouch=CreateItemOnObject("nw_it_mneck013"); //Amulet of Nat Armor +3
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 9:
     oPouch=CreateItemOnObject("nw_maarcl093"); //Nymph Cloak +3
     //SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 10:
     oPouch=CreateItemOnObject("nw_it_mboots006"); //Boots of Striding +2
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 11:
     oPouch=CreateItemOnObject("nw_it_mbracer013"); //Gauntlets of Ogre Power
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;

     case 12:
     oPouch=CreateItemOnObject("beastsummon002"); //Greater Totem
     SetIdentified(oPouch,FALSE);
     SetDroppableFlag(oPouch,TRUE);
     break;
    }
   }
 }
}
